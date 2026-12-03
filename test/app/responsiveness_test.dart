import 'dart:convert';
import 'dart:io';

import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';
import 'package:bee_fit/features/workout/data/dtos/catalog_dto.dart';
import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:bee_fit/features/workout/domain/catalog.dart';
import 'package:bee_fit/features/workout/presentation/providers/workout_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_auth_repository.dart';
import '../fakes/fake_cardio_repository.dart';
import '../fakes/fake_meal_repositories.dart';
import '../fakes/fake_profile_repository.dart';
import '../fakes/fake_workout_repository.dart';
import '../fakes/sample_sessions.dart';
import '../fakes/test_catalog.dart';
import '../helpers/finders.dart';
import '../helpers/test_app.dart';

/// Fase 7 (spec §11.6, §16): nenhuma tela pode estourar o layout nas
/// 3 resoluções de teste, com texto normal e com escala 1,3×.
///
/// Usa o catálogo real (nomes longos) e um perfil com nome longo.

const _sizes = <String, Size>{
  '360×640': Size(360, 640),
  '393×852': Size(393, 852),
  '430×932': Size(430, 932),
};
const _scales = [1.0, 1.3];

final Catalog _catalog = CatalogDto.fromJson(
  jsonDecode(File('assets/catalog/catalog.json').readAsStringSync())
      as Map<String, dynamic>,
).toEntity();

// testNow = 28/09/2026 10:00.
DateTime _at(int day, int hour) => DateTime(2026, 9, day, hour);

List<MealItem> _items() => [
  sampleItem('Peito de frango grelhado com ervas finas e azeite', grams: 180),
  sampleItem('Arroz integral com brócolis e cenoura ralada', grams: 150),
  sampleItem('Salada verde', grams: 1250.5, kcal: 1234.5),
];

FakeMealRepository _meals() => FakeMealRepository([
  sampleMeal('m1', _at(28, 8), type: MealType.breakfast, items: _items()),
  sampleMeal('m2', _at(28, 9), type: MealType.other, items: _items()),
  sampleMeal('m3', _at(27, 13), items: _items()),
  sampleMeal('m4', _at(26, 20), type: MealType.dinner, items: _items()),
]);

FakeWorkoutRepository _workouts({required bool active}) {
  final ids = _catalog.exercises.take(4).map((e) => e.id).toList();
  Map<String, List<(int, double)>> sets(double kg) => {
    for (final id in ids) id: [(12, kg), (10, kg + 2.5), (8, kg + 5)],
  };
  return FakeWorkoutRepository(
    active: active
        ? ActiveSession(
            startedAt: _at(28, 9),
            groupIds: const ['peito', 'costas', 'ombros'],
            exercises: [
              for (final id in ids)
                ActiveExercise(
                  exerciseId: id,
                  sets: const [
                    ActiveSet(reps: 12, weightKg: 102.5, done: true),
                    ActiveSet(),
                    ActiveSet(),
                  ],
                ),
            ],
          )
        : null,
    sessions: [
      for (final (i, day) in [3, 10, 17, 24, 28].indexed)
        sampleSession('s$i', _at(day, 7), sets(40 + i * 5.0)).copyWith(
          groupIds: const ['peito', 'costas', 'ombros'],
          totalVolume: 12345.5,
          records: [ids.first],
        ),
    ],
  );
}

TestApp _app({required bool active}) => TestApp(
  auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
  profiles: FakeProfileRepository({
    FakeAuthRepository.defaultUser.uid: sampleProfile(
      name: 'Maria Eduarda Albuquerque de Souza Nascimento',
      manualCalorieGoal: 2850,
    ).copyWith(reminderEnabled: true),
  }),
  catalog: FakeCatalogRepository(_catalog),
  meals: _meals(),
  workouts: _workouts(active: active),
  cardio: FakeCardioRepository([
    CardioEntry(
      id: 'c1',
      modalityId: _catalog.cardio.last.id,
      dateTime: _at(28, 6),
      durationMin: 125,
      distanceKm: 12.75,
      estimatedKcal: 1234,
    ),
  ]),
);

void _useScreen(WidgetTester tester, Size size, double scale) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

/// Abre cada rota e devolve as que lançaram erro (overflow incluído).
Future<List<String>> _visit(
  WidgetTester tester,
  TestApp app,
  List<String> routes,
) async {
  final failures = <String>[];
  for (final route in routes) {
    app.router.go(route);
    await tester.pumpAndSettle();
    final error = tester.takeException();
    if (error != null) failures.add('$route → $error');
  }
  return failures;
}

void main() {
  final exerciseId = _catalog.exercises.first.id;

  for (final MapEntry(key: label, value: size) in _sizes.entries) {
    for (final scale in _scales) {
      final variant = '$label, texto ${scale}x';

      testWidgets('sem login: $variant', (tester) async {
        _useScreen(tester, size, scale);
        final app = TestApp();
        await app.pump(tester);
        final failures = await _visit(tester, app, [
          AppRoutes.login,
          AppRoutes.forgotPassword,
          AppRoutes.signup,
          AppRoutes.signupData,
        ]);
        expect(failures, isEmpty);
      });

      testWidgets('com treino em andamento: $variant', (tester) async {
        _useScreen(tester, size, scale);
        final app = _app(active: true);
        await app.pump(tester);
        final failures = await _visit(tester, app, [
          AppRoutes.home,
          AppRoutes.workouts,
          AppRoutes.session,
          AppRoutes.exercise(exerciseId),
          AppRoutes.progressOf(exerciseId),
          AppRoutes.progressHistoryOf(exerciseId),
        ]);
        expect(failures, isEmpty);
      });

      testWidgets('sem treino em andamento: $variant', (tester) async {
        _useScreen(tester, size, scale);
        final app = _app(active: false);
        await app.pump(tester);
        final failures = await _visit(tester, app, [
          AppRoutes.home,
          AppRoutes.meals,
          AppRoutes.newMeal,
          AppRoutes.editMeal('m1'),
          AppRoutes.workouts,
          AppRoutes.sessionSummary,
          AppRoutes.cardio,
          AppRoutes.progress,
          AppRoutes.profile,
          AppRoutes.editProfile,
          AppRoutes.reminders,
        ]);

        // Resumo com dados (a sessão recém-finalizada fica em memória).
        app.container
            .read(lastFinishedSessionProvider.notifier)
            .set(app.workouts.sessions.last);
        failures.addAll(await _visit(tester, app, [AppRoutes.sessionSummary]));
        expect(failures, isEmpty);
      });

      testWidgets('estados vazios: $variant', (tester) async {
        _useScreen(tester, size, scale);
        final app = TestApp.signedIn(catalog: FakeCatalogRepository(_catalog));
        await app.pump(tester);
        final failures = await _visit(tester, app, [
          AppRoutes.home,
          AppRoutes.meals,
          AppRoutes.workouts,
          AppRoutes.progress,
          AppRoutes.profile,
        ]);
        expect(failures, isEmpty);
      });
    }
  }

  // Estados que só aparecem depois de uma interação, nas telas menor e
  // maior com texto 1,3×.
  for (final size in [_sizes.values.first, _sizes.values.last]) {
    final variant = '${size.width.toInt()}×${size.height.toInt()}, texto 1,3x';

    Future<void> check(WidgetTester tester, String step) async {
      await tester.pumpAndSettle();
      final error = tester.takeException();
      expect(error, isNull, reason: step);
    }

    Future<void> back(WidgetTester tester) async {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    testWidgets('T08: resultado da IA, itens e origem da foto: $variant', (
      tester,
    ) async {
      _useScreen(tester, size, 1.3);
      final app = _app(active: false);
      app.analysis.result = app.analysis.result.copyWith(items: _items());
      await app.pump(tester, start: AppRoutes.newMeal);

      await fillField(tester, 'O que você comeu?', 'almoço completo');
      await tester.tap(find.bySemanticsLabel('Analisar descrição'));
      await check(tester, 'resultado da análise');

      await scrollTo(tester, find.bySemanticsLabel('Editar itens'));
      await tester.tap(find.bySemanticsLabel('Editar itens'));
      await check(tester, 'T10 itens');
      await back(tester);

      await tester.tap(find.bySemanticsLabel('Analisar foto'));
      await check(tester, 'T11 origem da foto');
      await back(tester);

      app.analysis.error = const NetworkException();
      await fillField(tester, 'O que você comeu?', 'jantar');
      await tester.tap(find.bySemanticsLabel('Analisar descrição'));
      await check(tester, 'erro da análise');
    });

    testWidgets('T14: instruções, adicionar exercício e descanso: $variant', (
      tester,
    ) async {
      _useScreen(tester, size, 1.3);
      final app = TestApp.signedIn(
        workouts: FakeWorkoutRepository(
          active: samplePeitoSession(doneSet: true, at: _at(28, 9)),
        ),
      );
      await app.pump(tester, start: AppRoutes.exercise('supino'));
      await check(tester, 'T14 com timer de descanso');

      await tapText(tester, 'Ver instruções');
      await check(tester, 'instruções');
      await back(tester);

      await tapText(tester, 'Exercício');
      await check(tester, 'T15 adicionar exercício');
      await back(tester);

      app.router.go(AppRoutes.session);
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Mais opções'));
      await check(tester, 'menu da sessão');
    });

    testWidgets('erros de carregamento e diálogos: $variant', (tester) async {
      _useScreen(tester, size, 1.3);
      final meals = FakeMealRepository()..watchError = const NetworkException();
      final workouts = FakeWorkoutRepository()
        ..watchError = const NetworkException()
        ..sessionsError = const NetworkException();
      final app = TestApp.signedIn(meals: meals, workouts: workouts);
      await app.pump(tester);

      for (final route in [
        AppRoutes.home,
        AppRoutes.meals,
        AppRoutes.workouts,
        AppRoutes.progress,
        AppRoutes.profile,
      ]) {
        app.router.go(route);
        await check(tester, route);
      }

      await tapText(tester, 'Sair da conta');
      await check(tester, 'diálogo Sair da conta?');
      await tapText(tester, 'Cancelar');

      app.router.go(AppRoutes.editProfile);
      await tester.pumpAndSettle();
      await fillField(tester, 'Idade', '30');
      await back(tester);
      await check(tester, 'diálogo Descartar alterações?');
    });
  }
}
