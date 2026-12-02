import 'dart:typed_data';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/auth_providers.dart';
import 'package:bee_fit/features/meals/data/anthropic_meal_analysis_repository.dart';
import 'package:bee_fit/features/meals/data/firestore_meal_repository.dart';
import 'package:bee_fit/features/meals/domain/meal.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';
import 'package:bee_fit/features/meals/presentation/providers/meal_form_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_meal_repositories.dart';

void main() {
  late FakeMealRepository meals;
  late FakeMealAnalysisRepository analysis;
  late ProviderContainer container;
  var now = DateTime(2026, 9, 28, 12, 30, 45);

  setUp(() async {
    now = DateTime(2026, 9, 28, 12, 30, 45);
    meals = FakeMealRepository([
      sampleMeal('old', DateTime(2026, 9, 27, 20), type: MealType.dinner),
    ]);
    analysis = FakeMealAnalysisRepository();
    container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
        ),
        mealRepositoryProvider.overrideWithValue(meals),
        mealAnalysisRepositoryProvider.overrideWithValue(analysis),
        clockProvider.overrideWithValue(() => now),
      ],
      retry: (_, _) => null,
    );
    container.listen(authStateProvider, (_, _) {});
    await container.read(authStateProvider.future);
  });

  Future<(MealFormController, MealFormControllerProvider)> open({
    String? mealId,
    String? date,
    String? type,
  }) async {
    final provider = mealFormControllerProvider(
      mealId: mealId,
      date: date,
      type: type,
    );
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    return (container.read(provider.notifier), provider);
  }

  MealFormState stateOf(MealFormControllerProvider p) =>
      container.read(p).requireValue;

  group('nova refeição', () {
    test('agora (sem segundos) e tipo pelo horário', () async {
      final (_, p) = await open();
      expect(stateOf(p).dateTime, DateTime(2026, 9, 28, 12, 30));
      expect(stateOf(p).type, MealType.lunch);
      expect(stateOf(p).typeChosen, isFalse);
    });

    test('dia vindo do Histórico: esse dia com a hora atual', () async {
      final (_, p) = await open(date: '2026-09-25');
      expect(stateOf(p).dateTime, DateTime(2026, 9, 25, 12, 30));
      // Hoje (ou data inválida) usa agora.
      final (_, today) = await open(date: '2026-09-28');
      expect(stateOf(today).dateTime, DateTime(2026, 9, 28, 12, 30));
    });

    test('tipo da rota conta como escolha do usuário', () async {
      final (c, p) = await open(type: 'outros');
      expect(stateOf(p).type, MealType.other);
      c.setDateTime(DateTime(2026, 9, 28, 8));
      expect(stateOf(p).type, MealType.other);
    });

    test('mudar a hora refaz a pré-seleção até o usuário escolher', () async {
      final (c, p) = await open();
      c.setDateTime(DateTime(2026, 9, 28, 8));
      expect(stateOf(p).type, MealType.breakfast);
      c.setDateTime(DateTime(2026, 9, 28, 19));
      expect(stateOf(p).type, MealType.dinner);

      c.setType(MealType.snack);
      c.setDateTime(DateTime(2026, 9, 28, 8));
      expect(stateOf(p).type, MealType.snack);
    });
  });

  group('análise', () {
    test('texto substitui os itens e guarda a origem', () async {
      final (c, p) = await open();
      c.addManualItem(sampleItem('Suco'));
      expect(await c.analyzeText('  2 ovos e 1 pão  '), isTrue);

      expect(analysis.texts, ['2 ovos e 1 pão']);
      final s = stateOf(p);
      expect(s.currentItems.map((i) => i.name), [
        'Ovos mexidos',
        'Pão francês',
      ]);
      expect(s.lastAnalysis, MealSource.text);
      expect(s.analysis, AnalysisStatus.idle);
      expect(await c.analyzeText('   '), isFalse);
    });

    test('foto marca a origem como foto', () async {
      final (c, p) = await open();
      expect(await c.analyzePhoto(Uint8List(3)), isTrue);
      expect(analysis.photos, 1);
      expect(stateOf(p).lastAnalysis, MealSource.photo);
    });

    test('erro: mensagem, pode repetir; sem chave não repete', () async {
      final (c, p) = await open();
      analysis.error = AiException.fromCode(AiErrorCode.noFood);
      expect(await c.analyzeText('pedra'), isFalse);
      var s = stateOf(p);
      expect(s.analysis, AnalysisStatus.error);
      expect(s.analysisError, AiException.messageFor(AiErrorCode.noFood));
      expect(s.canRetry, isTrue);
      expect(s.failedAnalysis, MealSource.text);
      expect(s.lastText, 'pedra');

      analysis.error = AiException.fromCode(AiErrorCode.missingKey);
      await c.analyzePhoto(Uint8List(1));
      s = stateOf(p);
      expect(s.canRetry, isFalse);
      expect(s.failedAnalysis, MealSource.photo);

      c.addManualItem(sampleItem('Manual'));
      expect(stateOf(p).analysis, AnalysisStatus.idle);
    });
  });

  group('itens', () {
    test(
      'gramas recalculam a partir do original; remover e desfazer',
      () async {
        final (c, p) = await open();
        await c.analyzeText('ovos');
        c.setItemGrams(0, 200);
        c.setItemGrams(0, 50);
        final eggs = stateOf(p).items.first;
        expect(eggs.current.grams, 50);
        expect(eggs.current.kcal, 90);
        expect(eggs.original.kcal, 180);

        final removed = c.removeItem(0);
        expect(stateOf(p).items, hasLength(1));
        c.insertItem(0, removed);
        expect(stateOf(p).items.first, removed);
      },
    );

    test('item manual fica com origem manual', () async {
      final (c, p) = await open();
      c.addManualItem(sampleItem('Bolo'));
      expect(stateOf(p).currentItems.single.source, MealItemSource.manual);
    });
  });

  group('salvar', () {
    test('sem itens ou no futuro é recusado', () async {
      final (c, _) = await open();
      await expectLater(
        c.save(),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.message,
            'message',
            MealFormController.noItemsMessage,
          ),
        ),
      );
      c.addManualItem(sampleItem('Bolo'));
      c.setDateTime(DateTime(2026, 9, 28, 13));
      await expectLater(c.save(), throwsA(isA<ValidationException>()));
      expect(meals.meals, hasLength(1));
    });

    test('grava itens, totais, tipo e origem', () async {
      final (c, _) = await open();
      await c.analyzeText('ovos e pão');
      c.addManualItem(sampleItem('Café', kcal: 2));
      final saved = await c.save();

      expect(saved.id, isNotEmpty);
      final meal = meals.meals.last;
      expect(meal.type, MealType.lunch);
      expect(meal.source, MealSource.text);
      expect(meal.items, hasLength(3));
      expect(meal.totals.kcal, 180 + 150 + 2);
      expect(meal.createdAt, now);
    });

    test('só itens manuais → origem manual', () async {
      final (c, _) = await open();
      c.addManualItem(sampleItem('Bolo'));
      await c.save();
      expect(meals.meals.last.source, MealSource.manual);
    });
  });

  group('edição', () {
    test('carrega, detecta alteração, atualiza e exclui', () async {
      final (c, p) = await open(mealId: 'old');
      final s = stateOf(p);
      expect(s.isEditing, isTrue);
      expect(s.type, MealType.dinner);
      expect(s.typeChosen, isTrue);
      expect(s.isDirty, isFalse);

      c.setItemGrams(0, 200);
      expect(stateOf(p).isDirty, isTrue);
      c.setItemGrams(0, 100);
      expect(stateOf(p).isDirty, isFalse);

      c.setType(MealType.snack);
      await c.save();
      final updated = meals.meals.single;
      expect(updated.id, 'old');
      expect(updated.type, MealType.snack);
      expect(updated.source, MealSource.text);
      expect(updated.createdAt, DateTime(2026, 9, 27, 20));
      expect(updated.updatedAt, now);

      await c.delete();
      expect(meals.meals, isEmpty);
    });

    test('refeição inexistente → erro', () async {
      final provider = mealFormControllerProvider(mealId: 'nada');
      container.listen(provider, (_, _) {});
      await expectLater(
        container.read(provider.future),
        throwsA(isA<NotFoundException>()),
      );
    });
  });
}
