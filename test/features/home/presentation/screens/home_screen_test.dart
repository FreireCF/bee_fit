import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/widgets/bee_error_state.dart';
import 'package:bee_fit/core/design_system/widgets/bee_streak_badge.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_cardio_repository.dart';
import '../../../../fakes/fake_meal_repositories.dart';
import '../../../../fakes/fake_profile_repository.dart';
import '../../../../fakes/fake_workout_repository.dart';
import '../../../../fakes/sample_sessions.dart';
import '../../../../fakes/test_catalog.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

// testNow = 28/09/2026 10:00. Perfil de exemplo: meta 1.850 kcal, 69 kg,
// emagrecer → proteína 138 g, gorduras 51 g, carboidratos 209 g.

CardioEntry _run(DateTime at) => CardioEntry(
  id: 'c1',
  modalityId: 'corrida',
  dateTime: at,
  durationMin: 30,
  distanceKm: 5,
  estimatedKcal: 300,
);

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

void main() {
  group('T06 Início', () {
    testWidgets('sem registros: metas, zero consumido e Nenhum treino hoje', (
      tester,
    ) async {
      useSmallPhone(tester);
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);

      expect(find.text('BeeFit'), findsOneWidget);
      expect(find.bySemanticsLabel('Sequência de 0 dias'), findsOneWidget);
      expect(find.text('Calorias diárias'), findsOneWidget);
      expect(find.text('0 de 1.850 kcal'), findsOneWidget);
      expect(find.text('0g / 138g'), findsOneWidget);
      expect(find.text('0g / 209g'), findsOneWidget);
      expect(find.text('0g / 51g'), findsOneWidget);
      await scrollTo(tester, find.text('Nenhum treino hoje'));
      expect(find.text('Nenhum treino hoje'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('soma as refeições de hoje (ignora as de ontem)', (
      tester,
    ) async {
      final app = TestApp.signedIn(
        meals: FakeMealRepository([
          sampleMeal('m1', DateTime(2026, 9, 28, 8)),
          sampleMeal('m0', DateTime(2026, 9, 27, 20)),
        ]),
      );
      await app.pump(tester, start: AppRoutes.home);

      // Itens de exemplo: 130 + 76 kcal; 2,5 + 2,5 g P; 28 + 28 g C; 0,3 + 0,3 g G.
      expect(find.text('206 de 1.850 kcal'), findsOneWidget);
      expect(find.text('5g / 138g'), findsOneWidget);
      expect(find.text('56g / 209g'), findsOneWidget);
      expect(find.text('0,6g / 51g'), findsOneWidget);
      expect(find.bySemanticsLabel('Sequência de 2 dias'), findsOneWidget);
    });

    testWidgets('reflete na hora a refeição registrada e o streak', (
      tester,
    ) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      expect(find.text('0 de 1.850 kcal'), findsOneWidget);

      await app.meals.addMeal(
        FakeAuthRepository.defaultUser.uid,
        sampleMeal('', DateTime(2026, 9, 28, 9)),
      );
      await tester.pumpAndSettle();

      expect(find.text('206 de 1.850 kcal'), findsOneWidget);
      expect(find.bySemanticsLabel('Sequência de 1 dia'), findsOneWidget);
    });

    testWidgets('meta manual substitui a calculada', (tester) async {
      final app = TestApp.signedIn();
      app.profiles.profiles[FakeAuthRepository.defaultUser.uid] = sampleProfile(
        manualCalorieGoal: 2000,
      );
      await app.pump(tester, start: AppRoutes.home);
      expect(find.text('0 de 2.000 kcal'), findsOneWidget);
    });

    testWidgets('Registrar refeição abre a T08 e voltar retorna à Home', (
      tester,
    ) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      await tapText(tester, 'Registrar refeição');
      expect(app.location, AppRoutes.newMeal);

      await _back(tester);
      expect(app.location, AppRoutes.home);
    });

    testWidgets('musculação de hoje: título, duração, volume e exercícios', (
      tester,
    ) async {
      final session = sampleSession('s1', DateTime(2026, 9, 28, 7), {
        'supino': [(10, 60)],
        'crucifixo': [(10, 20)],
      }).copyWith(totalVolume: 800);
      final app = TestApp.signedIn(
        workouts: FakeWorkoutRepository(sessions: [session]),
      );
      await app.pump(tester, start: AppRoutes.home);
      await scrollTo(tester, find.text('Musculação'));

      expect(find.text('Peito'), findsOneWidget);
      expect(find.text('Musculação'), findsOneWidget);
      expect(find.text('1h 00min'), findsOneWidget);
      expect(find.text('800 kg'), findsOneWidget);
      expect(find.text('2 exercícios'), findsOneWidget);
      expect(find.text('Nenhum treino hoje'), findsNothing);
    });

    testWidgets('mostra o treino mais recente de hoje (cardio depois)', (
      tester,
    ) async {
      final app = TestApp.signedIn(
        workouts: FakeWorkoutRepository(
          sessions: [
            sampleSession('s1', DateTime(2026, 9, 28, 6), {
              'supino': [(10, 60)],
            }),
          ],
        ),
        cardio: FakeCardioRepository([_run(DateTime(2026, 9, 28, 8))]),
      );
      await app.pump(tester, start: AppRoutes.home);
      await scrollTo(tester, find.text('Corrida'));

      expect(find.text('Corrida'), findsOneWidget);
      expect(find.text('Cardio'), findsOneWidget);
      expect(find.text('30 min'), findsOneWidget);
      expect(find.text('5 km'), findsOneWidget);
      expect(find.text('300 kcal'), findsOneWidget);
      expect(find.text('Musculação'), findsNothing);
    });

    testWidgets('treino de ontem não aparece', (tester) async {
      final app = TestApp.signedIn(
        cardio: FakeCardioRepository([_run(DateTime(2026, 9, 27, 18))]),
      );
      await app.pump(tester, start: AppRoutes.home);
      await scrollTo(tester, find.text('Nenhum treino hoje'));
      expect(find.text('Nenhum treino hoje'), findsOneWidget);
      expect(find.text('Corrida'), findsNothing);
    });

    testWidgets('Registrar treino troca para a aba Treinos', (tester) async {
      final app = TestApp.signedIn(
        cardio: FakeCardioRepository([_run(DateTime(2026, 9, 28, 8))]),
      );
      await app.pump(tester, start: AppRoutes.home);
      await tapText(tester, 'Registrar treino');
      expect(app.location, AppRoutes.workouts);

      await _back(tester);
      expect(app.location, AppRoutes.home);
    });

    testWidgets('treino em andamento: Continuar treino abre a sessão', (
      tester,
    ) async {
      final app = TestApp.signedIn(
        workouts: FakeWorkoutRepository(active: samplePeitoSession()),
      );
      await app.pump(tester, start: AppRoutes.home);
      await scrollTo(tester, find.text('Treino em andamento'));

      expect(find.text('Treino em andamento'), findsOneWidget);
      expect(find.text('Registrar treino'), findsNothing);
      await tapText(tester, 'Continuar treino');
      expect(app.location, AppRoutes.session);

      // A sessão fica sobre a T12, na aba Treinos.
      await _back(tester);
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('erro ao carregar refeições: BeeErrorState no card', (
      tester,
    ) async {
      final meals = FakeMealRepository()..watchError = const NetworkException();
      final app = TestApp.signedIn(meals: meals);
      await app.pump(tester, start: AppRoutes.home);

      expect(find.byType(BeeErrorState), findsWidgets);
      expect(find.text(const NetworkException().message), findsWidgets);

      meals.watchError = null;
      await tapText(tester, 'Tentar novamente');
      expect(find.text('0 de 1.850 kcal'), findsOneWidget);
    });

    testWidgets('badge de streak também na T12', (tester) async {
      final app = TestApp.signedIn(
        meals: FakeMealRepository([sampleMeal('m1', DateTime(2026, 9, 28, 8))]),
      );
      await app.pump(tester, start: AppRoutes.workouts);
      expect(find.byType(BeeStreakBadge), findsOneWidget);
      expect(find.bySemanticsLabel('Sequência de 1 dia'), findsOneWidget);
    });
  });
}
