import 'dart:async';

import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/widgets/widgets.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/meals/domain/meal.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';
import 'package:bee_fit/features/meals/presentation/screens/meal_form_screen.dart';
import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_cardio_repository.dart';
import '../../../../fakes/fake_meal_repositories.dart';
import '../../../../fakes/fake_workout_repository.dart';
import '../../../../fakes/sample_sessions.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

// "Agora" dos testes: segunda, 28/09/2026, 10:00.

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

/// Tela alta: o formulário inteiro cabe sem rolar.
void _tallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1290, 2796);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

BeeOptionCard _typeCard(WidgetTester tester, String label) =>
    tester.widget<BeeOptionCard>(find.widgetWithText(BeeOptionCard, label));

Future<void> _describe(WidgetTester tester, String text) async {
  await fillField(tester, 'O que você comeu?', text);
  await tester.tap(find.bySemanticsLabel('Analisar descrição'));
  await tester.pumpAndSettle();
}

/// Abre a T08 a partir do Histórico (a origem fica na pilha).
Future<TestApp> _openNewFromHistory(WidgetTester tester, {TestApp? app}) async {
  final a = app ?? TestApp.signedIn();
  await a.pump(tester, start: AppRoutes.meals);
  await tapText(tester, 'Registrar refeição');
  expect(find.byType(MealFormScreen), findsOneWidget);
  return a;
}

void main() {
  group('T07 Histórico', () {
    testWidgets('hoje sem refeições: estado vazio', (tester) async {
      useSmallPhone(tester);
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.meals);

      expect(find.text('Refeições de hoje'), findsOneWidget);
      expect(
        find.text('Nenhuma refeição registrada neste dia'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('lista as refeições do dia em ordem e o lápis edita', (
      tester,
    ) async {
      final app = TestApp.signedIn(
        meals: FakeMealRepository([
          sampleMeal(
            'almoco',
            DateTime(2026, 9, 28, 9, 30),
            type: MealType.lunch,
          ),
          sampleMeal(
            'cafe',
            DateTime(2026, 9, 28, 7, 15),
            type: MealType.breakfast,
          ),
          sampleMeal('ontem', DateTime(2026, 9, 27, 20)),
        ]),
      );
      await app.pump(tester, start: AppRoutes.meals);

      final cafe = tester.getTopLeft(find.text('Café da manhã · 07:15'));
      final almoco = tester.getTopLeft(find.text('Almoço · 09:30'));
      expect(cafe.dy, lessThan(almoco.dy));
      expect(find.text('Total: 206 kcal'), findsNWidgets(2));
      expect(find.textContaining('· 20:00'), findsNothing);

      await tester.tap(find.bySemanticsLabel('Editar Café da manhã das 07:15'));
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.editMeal('cafe'));
      expect(find.text('Editar refeição'), findsOneWidget);
    });

    testWidgets('semanas, dias futuros e dias com registro', (tester) async {
      final app = TestApp.signedIn(
        meals: FakeMealRepository([
          sampleMeal('sab', DateTime(2026, 9, 26, 12)),
        ]),
        cardio: FakeCardioRepository([
          CardioEntry(
            modalityId: 'corrida',
            dateTime: DateTime(2026, 9, 24, 7),
            durationMin: 30,
            estimatedKcal: 300,
          ),
        ]),
        workouts: FakeWorkoutRepository(
          sessions: [
            sampleSession('s', DateTime(2026, 9, 22, 18), {
              'supino': [(10, 50)],
            }),
          ],
        ),
      );
      await app.pump(tester, start: AppRoutes.meals);

      // Semana atual: a seta › fica desabilitada; terça (29) é futuro.
      final next = tester.widget<IconButton>(
        find.ancestor(
          of: find.bySemanticsLabel('Próxima semana'),
          matching: find.byType(IconButton),
        ),
      );
      expect(next.onPressed, isNull);
      await tester.tap(find.text('29'));
      await tester.pumpAndSettle();
      expect(find.text('Refeições de hoje'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Semana anterior'));
      await tester.pumpAndSettle();
      // Mantém o dia da semana: segunda 21.
      expect(find.text('Refeições de 21/09/2026'), findsOneWidget);
      expect(find.text('21 set – 27 set'), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('sábado, 26 de setembro.*com registro')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('quinta, 24 de setembro.*com registro')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('terça, 22 de setembro.*com registro')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('segunda, 21 de setembro.*com registro')),
        findsNothing,
      );

      await tester.tap(find.text('26'));
      await tester.pumpAndSettle();
      expect(find.text('Almoço · 12:00'), findsOneWidget);

      // Registrar pelo Histórico leva o dia escolhido.
      await tapText(tester, 'Registrar refeição');
      expect(app.location, AppRoutes.newMealWith(date: DateTime(2026, 9, 26)));
      expect(find.text('26/09/2026'), findsOneWidget);
      expect(find.text('10:00'), findsOneWidget);
    });
  });

  group('T08 Adicionar refeição', () {
    testWidgets('pela Home: tipo pelo horário, análise e salvar volta à Home', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      await tapText(tester, 'Registrar refeição');

      expect(find.byType(BeeBottomNav), findsNothing);
      expect(_typeCard(tester, 'Almoço').selected, isTrue);
      expect(find.text('Outros'), findsOneWidget);

      await _describe(tester, '2 ovos mexidos e 1 pão');
      expect(app.analysis.texts, ['2 ovos mexidos e 1 pão']);
      expect(find.text('Ovos mexidos'), findsOneWidget);
      expect(find.text('Pão francês'), findsOneWidget);
      expect(find.text('Total: 330 kcal'), findsOneWidget);

      await tapText(tester, 'Registrar refeição');
      expect(app.location, AppRoutes.home);
      expect(find.text('Refeição registrada'), findsOneWidget);
      final meal = app.meals.meals.single;
      expect(meal.type, MealType.lunch);
      expect(meal.source, MealSource.text);
      expect(meal.dateTime, testNow);
    });

    testWidgets('durante a análise: carregando e botões desabilitados', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      app.analysis.gate = Completer<void>();

      await fillField(tester, 'O que você comeu?', 'arroz');
      await tester.tap(find.bySemanticsLabel('Analisar descrição'));
      await tester.pump();
      expect(find.text('Analisando sua refeição…'), findsOneWidget);
      expect(
        tester
            .widget<BeeButton>(
              find.widgetWithText(BeeButton, 'Registrar refeição'),
            )
            .onPressed,
        isNull,
      );

      app.analysis.gate!.complete();
      await tester.pumpAndSettle();
      expect(find.text('Ovos mexidos'), findsOneWidget);
    });

    testWidgets('sem comida: mensagem, Tentar novamente e item manual', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      app.analysis.error = AiException.fromCode(AiErrorCode.noFood);

      await _describe(tester, 'uma pedra');
      expect(
        find.text(
          'Não identificamos alimentos. Tente outra foto ou descreva a refeição.',
        ),
        findsOneWidget,
      );
      expect(find.text('Adicionar item manualmente'), findsOneWidget);

      app.analysis.error = null;
      await tapText(tester, 'Tentar novamente');
      expect(app.analysis.texts, ['uma pedra', 'uma pedra']);
      expect(find.text('Ovos mexidos'), findsOneWidget);
    });

    testWidgets('sem chave: só o item manual, que funciona sem IA', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      app.analysis.error = AiException.fromCode(AiErrorCode.missingKey);

      await _describe(tester, 'arroz');
      expect(
        find.text('Análise indisponível: chave da API não configurada'),
        findsOneWidget,
      );
      expect(find.text('Tentar novamente'), findsNothing);

      await tapText(tester, 'Adicionar item manualmente');
      await fillField(tester, 'Nome', 'Bolo de cenoura');
      await fillField(tester, 'Quantidade', '80');
      await fillField(tester, 'Calorias', '290,5');
      await fillField(tester, 'Proteína', '4');
      await fillField(tester, 'Carbo', '40');
      await fillField(tester, 'Gordura', '12');
      await tapText(tester, 'Adicionar');
      expect(find.text('Bolo de cenoura'), findsOneWidget);
      expect(find.text('Total: 291 kcal'), findsOneWidget);

      await tapText(tester, 'Registrar refeição');
      expect(app.location, AppRoutes.meals);
      final meal = app.meals.meals.single;
      expect(meal.source, MealSource.manual);
      expect(meal.items.single.kcal, 290.5);
    });

    testWidgets('item manual: campos obrigatórios', (tester) async {
      _tallPhone(tester);
      await _openNewFromHistory(tester);
      await tapText(tester, 'Adicionar item manualmente');
      await tapText(tester, 'Adicionar');
      expect(find.text('Informe o nome do alimento.'), findsOneWidget);
      expect(find.text('Informe um valor (0 ou mais).'), findsNWidgets(5));
    });

    testWidgets('nova análise com itens pede para substituir', (tester) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      await _describe(tester, 'ovos');

      app.analysis.result = app.analysis.result.copyWith(
        items: [sampleItem('Tapioca', kcal: 200)],
      );
      await _describe(tester, 'tapioca');
      expect(find.text('Substituir os itens atuais?'), findsOneWidget);
      await tapText(tester, 'Manter itens');
      expect(find.text('Ovos mexidos'), findsOneWidget);
      expect(app.analysis.texts, ['ovos']);

      await tester.tap(find.bySemanticsLabel('Analisar descrição'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Substituir');
      expect(find.text('Tapioca'), findsOneWidget);
      expect(find.text('Ovos mexidos'), findsNothing);
    });

    testWidgets('foto: origem, análise e origem foto ao salvar', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);

      await tester.tap(find.bySemanticsLabel('Analisar foto'));
      await tester.pumpAndSettle();
      expect(
        find.text('A foto é usada só para a análise e não fica salva.'),
        findsOneWidget,
      );
      await tapText(tester, 'Escolher da galeria');
      expect(app.analysis.photos, 1);
      expect(find.text('Ovos mexidos'), findsOneWidget);

      await tapText(tester, 'Registrar refeição');
      expect(app.meals.meals.single.source, MealSource.photo);
    });

    testWidgets('T10: gramas recalculam; remover tem Desfazer', (tester) async {
      _tallPhone(tester);
      await _openNewFromHistory(tester);
      await _describe(tester, 'ovos e pão');

      await tester.tap(find.bySemanticsLabel('Editar itens'));
      await tester.pumpAndSettle();
      expect(find.text('180 kcal'), findsOneWidget);

      // Ovos mexidos: 100 g (o pão tem 50 g).
      await tester.enterText(find.widgetWithText(TextField, '100'), '200');
      await tester.pump();
      expect(find.text('360 kcal'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Remover item').last);
      await tester.pumpAndSettle();
      expect(find.text('Pão francês removido'), findsOneWidget);
      expect(find.text('150 kcal'), findsNothing);
      await tester.tap(find.text('Desfazer'));
      await tester.pumpAndSettle();
      expect(find.text('150 kcal'), findsOneWidget);

      await tapText(tester, 'Concluir');
      expect(find.text('200 g'), findsOneWidget);
      expect(find.text('Total: 510 kcal'), findsOneWidget);
    });

    testWidgets('salvar sem itens mostra o erro', (tester) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      await tapText(tester, 'Registrar refeição');
      expect(
        find.text('Adicione ao menos um item à refeição.'),
        findsOneWidget,
      );
      expect(app.meals.meals, isEmpty);
      expect(find.byType(MealFormScreen), findsOneWidget);
    });

    testWidgets('trocar o tipo e escolher Outros', (tester) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      await tapText(tester, 'Outros');
      expect(_typeCard(tester, 'Outros').selected, isTrue);
      expect(_typeCard(tester, 'Almoço').selected, isFalse);

      await _describe(tester, 'ovos');
      await tapText(tester, 'Registrar refeição');
      expect(app.meals.meals.single.type, MealType.other);
    });

    testWidgets('voltar sem nada sai; com texto ou itens pede confirmação', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = await _openNewFromHistory(tester);
      await _back(tester);
      expect(app.location, AppRoutes.meals);

      await tapText(tester, 'Registrar refeição');
      await fillField(tester, 'O que você comeu?', 'arroz');
      await _back(tester);
      expect(find.text('Descartar refeição?'), findsOneWidget);
      await tapText(tester, 'Continuar editando');
      expect(find.byType(MealFormScreen), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Voltar'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Descartar');
      expect(app.location, AppRoutes.meals);
      expect(app.meals.meals, isEmpty);
    });
  });

  group('T09 Editar refeição', () {
    TestApp withMeal() => TestApp.signedIn(
      meals: FakeMealRepository([
        sampleMeal(
          'm1',
          DateTime(2026, 9, 28, 8),
          type: MealType.breakfast,
          items: [
            sampleItem('Iogurte', kcal: 100),
            sampleItem('Granola', kcal: 120),
          ],
        ),
      ]),
    );

    Future<void> openEdit(WidgetTester tester, TestApp app) async {
      await app.pump(tester, start: AppRoutes.meals);
      await tester.tap(find.bySemanticsLabel(RegExp('^Editar Café da manhã')));
      await tester.pumpAndSettle();
    }

    testWidgets('preenchida; salvar alterações volta ao Histórico', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = withMeal();
      await openEdit(tester, app);

      expect(find.text('Editar refeição'), findsOneWidget);
      expect(find.text('Salvar alterações'), findsOneWidget);
      expect(find.text('Excluir refeição'), findsOneWidget);
      expect(_typeCard(tester, 'Café da manhã').selected, isTrue);
      expect(find.text('Iogurte'), findsOneWidget);
      expect(find.text('08:00'), findsOneWidget);

      await tapText(tester, 'Lanche');
      await tapText(tester, 'Salvar alterações');
      expect(app.location, AppRoutes.meals);
      expect(find.text('Alterações salvas'), findsOneWidget);
      expect(app.meals.meals.single.type, MealType.snack);
      expect(find.text('Lanche · 08:00'), findsOneWidget);
    });

    testWidgets('sem alteração sai direto; com alteração pede confirmação', (
      tester,
    ) async {
      _tallPhone(tester);
      final app = withMeal();
      await openEdit(tester, app);
      await _back(tester);
      expect(app.location, AppRoutes.meals);

      await tester.tap(find.bySemanticsLabel(RegExp('^Editar Café da manhã')));
      await tester.pumpAndSettle();
      await tapText(tester, 'Jantar');
      await _back(tester);
      expect(find.text('Descartar alterações?'), findsOneWidget);
      await tapText(tester, 'Descartar');
      expect(app.location, AppRoutes.meals);
      expect(app.meals.meals.single.type, MealType.breakfast);
    });

    testWidgets('excluir com confirmação', (tester) async {
      _tallPhone(tester);
      final app = withMeal();
      await openEdit(tester, app);

      await tapText(tester, 'Excluir refeição');
      expect(find.text('Esta ação não pode ser desfeita.'), findsOneWidget);
      await tapText(tester, 'Cancelar');
      expect(app.meals.meals, hasLength(1));

      await tapText(tester, 'Excluir refeição');
      await tapText(tester, 'Excluir');
      expect(app.location, AppRoutes.meals);
      expect(find.text('Refeição excluída'), findsOneWidget);
      expect(app.meals.meals, isEmpty);
      expect(
        find.text('Nenhuma refeição registrada neste dia'),
        findsOneWidget,
      );
    });

    testWidgets('refeição inexistente: erro', (tester) async {
      final app = withMeal();
      await app.pump(tester, start: AppRoutes.editMeal('nada'));
      expect(find.text('Esta refeição não existe mais.'), findsOneWidget);
    });
  });
}
