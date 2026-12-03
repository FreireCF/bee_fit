import 'package:bee_fit/app/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_meal_repositories.dart';
import '../fakes/fake_workout_repository.dart';
import '../fakes/sample_sessions.dart';
import '../fakes/test_catalog.dart';
import '../helpers/finders.dart';
import '../helpers/test_app.dart';

/// Fase 7 (spec RNF07, §14.12): alvos de toque ≥ 44 px e todo alvo de
/// toque com rótulo, em todas as telas.
///
/// O contraste fica fora: a cor primária da paleta aprovada (§11.1) dá
/// 3,65:1 com texto branco, abaixo dos 4,5:1 do guia (ver P18).

/// Mínimo da spec (44 px), em vez dos 48 do guia do Android.
const _tapTarget44 = MinimumTapTargetGuideline(
  size: Size(44, 44),
  link: 'spec RNF07',
);

Future<List<String>> _audit(WidgetTester tester, String route) async {
  final problems = <String>[];
  for (final (name, guideline) in [
    ('toque ≥ 44 px', _tapTarget44),
    ('rótulo', labeledTapTargetGuideline),
  ]) {
    final result = await guideline.evaluate(tester);
    if (!result.passed) problems.add('$route [$name]: ${result.reason}');
  }
  return problems;
}

void main() {
  testWidgets('telas sem login', (tester) async {
    useSmallPhone(tester);
    final handle = tester.ensureSemantics();
    final app = TestApp();
    await app.pump(tester);
    final problems = <String>[];
    for (final route in [
      AppRoutes.login,
      AppRoutes.forgotPassword,
      AppRoutes.signup,
      AppRoutes.signupData,
    ]) {
      app.router.go(route);
      await tester.pumpAndSettle();
      problems.addAll(await _audit(tester, route));
    }
    handle.dispose();
    expect(problems, isEmpty, reason: problems.join('\n'));
  });

  testWidgets('telas do app', (tester) async {
    useSmallPhone(tester);
    final handle = tester.ensureSemantics();
    final app = TestApp.signedIn(
      meals: FakeMealRepository([sampleMeal('m1', DateTime(2026, 9, 28, 8))]),
      workouts: FakeWorkoutRepository(
        active: samplePeitoSession(),
        sessions: sampleSupinoHistory(),
      ),
    );
    await app.pump(tester);
    final problems = <String>[];
    for (final route in [
      AppRoutes.home,
      AppRoutes.meals,
      AppRoutes.newMeal,
      AppRoutes.editMeal('m1'),
      AppRoutes.workouts,
      AppRoutes.session,
      AppRoutes.exercise('supino'),
      AppRoutes.cardio,
      AppRoutes.progressOf('supino'),
      AppRoutes.progressHistoryOf('supino'),
      AppRoutes.profile,
      AppRoutes.editProfile,
      AppRoutes.reminders,
    ]) {
      app.router.go(route);
      await tester.pumpAndSettle();
      problems.addAll(await _audit(tester, route));
    }
    handle.dispose();
    expect(problems, isEmpty, reason: problems.join('\n'));
  });
}
