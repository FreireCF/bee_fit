import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/widgets.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/workout/presentation/widgets/history_row.dart';
import 'package:bee_fit/features/workout/presentation/widgets/progress_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_workout_repository.dart';
import '../../../../fakes/sample_sessions.dart';
import '../../../../fakes/test_catalog.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

TestApp _withHistory({bool active = false}) => TestApp.signedIn(
  workouts: FakeWorkoutRepository(
    sessions: sampleSupinoHistory(),
    active: active ? samplePeitoSession() : null,
  ),
);

/// Abre a T18 pelo ícone da T12.
Future<void> _openFromWorkouts(WidgetTester tester, TestApp app) async {
  await app.pump(tester, start: AppRoutes.workouts);
  await tester.tap(find.bySemanticsLabel('Progresso'));
  await tester.pumpAndSettle();
}

/// Valor em destaque do card de estatística (os rótulos do eixo do gráfico
/// podem ter o mesmo texto).
Finder _bigNumber(String text) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      w.data == text &&
      w.style?.fontSize == AppTypography.bigNumber.fontSize,
);

String? _recordSession(WidgetTester tester) => tester
    .widgetList<HistoryRow>(find.byType(HistoryRow))
    .where((r) => r.isRecord)
    .map((r) => r.point.sessionId)
    .singleOrNull;

void main() {
  group('T17 Cardio', () {
    Future<TestApp> openCardio(WidgetTester tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.workouts);
      await tapText(tester, 'Cardio');
      expect(app.location, AppRoutes.cardio);
      return app;
    }

    testWidgets('kcal em tempo real: MET × peso × tempo', (tester) async {
      useSmallPhone(tester);
      await openCardio(tester);

      expect(find.text('—'), findsOneWidget);
      await tapText(tester, 'Corrida');
      await fillField(tester, 'Duração', '30');
      // 9,8 × 69 kg × 30 / 60 = 338
      expect(find.text('338'), findsOneWidget);
      expect(
        find.text('Pelo MET da modalidade e o seu peso (69 kg).'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('sem modalidade ou duração não salva', (tester) async {
      final app = await openCardio(tester);
      await tapText(tester, 'Salvar cardio');

      expect(find.text('Selecione a modalidade.'), findsOneWidget);
      expect(find.text('Entre 1 e 600 minutos.'), findsOneWidget);
      expect(app.cardio.entries, isEmpty);

      await fillField(tester, 'Duração', '700');
      await tapText(tester, 'Salvar cardio');
      expect(find.text('Entre 1 e 600 minutos.'), findsOneWidget);
    });

    testWidgets('salvar grava, mostra a SnackBar e volta para a T12', (
      tester,
    ) async {
      final app = await openCardio(tester);
      await tapText(tester, 'Corrida');
      await fillField(tester, 'Duração', '30');
      await fillField(tester, 'Distância (opcional)', '5,5');
      await tapText(tester, 'Salvar cardio');

      expect(app.location, AppRoutes.workouts);
      expect(find.text('Cardio registrado'), findsOneWidget);
      final entry = app.cardio.entries.single;
      expect(entry.modalityId, 'corrida');
      expect(entry.durationMin, 30);
      expect(entry.distanceKm, 5.5);
      expect(entry.estimatedKcal, 338);
      expect(entry.dateTime, testNow);
    });

    testWidgets('voltar sem nada preenchido sai direto', (tester) async {
      final app = await openCardio(tester);
      await _back(tester);
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('voltar com campo preenchido pede confirmação', (tester) async {
      final app = await openCardio(tester);
      await fillField(tester, 'Duração', '20');

      await _back(tester);
      expect(find.text('Descartar cardio?'), findsOneWidget);
      await tapText(tester, 'Continuar editando');
      expect(app.location, AppRoutes.cardio);

      await tester.tap(find.bySemanticsLabel('Voltar'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Descartar');
      expect(app.location, AppRoutes.workouts);
      expect(app.cardio.entries, isEmpty);
    });
  });

  group('T18 Progresso', () {
    testWidgets('sem treinos: estado vazio', (tester) async {
      final app = TestApp.signedIn();
      await _openFromWorkouts(tester, app);

      expect(app.location, AppRoutes.progress);
      expect(
        find.text('Finalize um treino para ver seu progresso'),
        findsOneWidget,
      );
    });

    testWidgets('pela T12: exercício mais recente, carga, delta e recorde', (
      tester,
    ) async {
      useSmallPhone(tester);
      final app = _withHistory();
      await _openFromWorkouts(tester, app);

      expect(find.text('Exercício supino'), findsOneWidget);
      // Última sessão do período (3M): 62,5 kg; primeira: 55 kg.
      expect(_bigNumber('62,5'), findsOneWidget);
      expect(find.text('+7,5 kg em 3 meses'), findsOneWidget);
      expect(find.byType(ProgressChart), findsOneWidget);

      // Últimos treinos: 3 linhas, sem chevron; recorde na s2 (20 ago).
      expect(find.byType(HistoryRow), findsNWidgets(3));
      expect(find.text('25 set'), findsOneWidget);
      expect(find.text('20 ago'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
      expect(_recordSession(tester), 's2');
      expect(tester.takeException(), isNull);

      await _back(tester);
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('troca de métrica e de período', (tester) async {
      // Tela alta: tudo cabe sem rolar (a lista é preguiçosa).
      tester.view.physicalSize = const Size(1290, 2796);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final app = _withHistory();
      await _openFromWorkouts(tester, app);

      await tapText(tester, '1M');
      expect(find.text('+2,5 kg em 1 mês'), findsOneWidget);

      await tapText(tester, 'Repetições');
      // 1M: s3 (12 reps) → s4 (10 reps).
      expect(_bigNumber('10'), findsOneWidget);
      expect(find.text('-2 reps em 1 mês'), findsOneWidget);

      await tapText(tester, 'Volume');
      expect(_bigNumber('625'), findsOneWidget);
      expect(find.text('-695 kg em 1 mês'), findsOneWidget);

      await tapText(tester, '6M');
      expect(find.text('+225 kg em 6 meses'), findsOneWidget);
    });

    testWidgets('seletor lista só os exercícios treinados', (tester) async {
      final app = _withHistory();
      await _openFromWorkouts(tester, app);

      await tester.tap(find.bySemanticsLabel(RegExp('Trocar exercício')));
      await tester.pumpAndSettle();
      expect(find.text('Escolha o exercício'), findsOneWidget);
      expect(find.text('Exercício crucifixo'), findsOneWidget);
      expect(find.text('Exercício remada'), findsNothing);

      await tapText(tester, 'Exercício crucifixo');
      expect(find.text('Escolha o exercício'), findsNothing);
      expect(_bigNumber('20'), findsOneWidget);
      expect(find.text('+0 kg em 3 meses'), findsOneWidget);
      expect(find.byType(HistoryRow), findsOneWidget);
      // 20 kg é a maior carga do crucifixo: recorde na única sessão.
      expect(_recordSession(tester), 's3');
    });

    testWidgets('pela T14: já vem com o exercício e volta para a T14', (
      tester,
    ) async {
      final app = _withHistory(active: true);
      await app.pump(tester, start: AppRoutes.exercise('crucifixo'));

      await tapText(tester, 'Progresso');
      expect(app.location, AppRoutes.progressOf('crucifixo'));
      expect(find.text('Exercício crucifixo'), findsOneWidget);

      await _back(tester);
      expect(app.location, AppRoutes.exercise('crucifixo'));
    });

    testWidgets('pela T14 sem histórico do exercício: estado vazio', (
      tester,
    ) async {
      final app = _withHistory(active: true);
      await app.pump(tester, start: AppRoutes.exercise('flexao'));
      await tapText(tester, 'Progresso');

      expect(find.text('Exercício flexao'), findsOneWidget);
      expect(
        find.text('Este exercício ainda não tem treinos finalizados.'),
        findsOneWidget,
      );
    });

    testWidgets('erro com Tentar novamente', (tester) async {
      final app = _withHistory();
      app.workouts.sessionsError = const NetworkException();
      await _openFromWorkouts(tester, app);

      expect(find.byType(BeeErrorState), findsOneWidget);
      app.workouts.sessionsError = null;
      await tapText(tester, 'Tentar novamente');
      expect(find.text('Exercício supino'), findsOneWidget);
    });
  });

  group('T19 Ver tudo', () {
    testWidgets('todas as sessões, mais recentes primeiro; volta à T18', (
      tester,
    ) async {
      useSmallPhone(tester);
      final app = _withHistory();
      await _openFromWorkouts(tester, app);

      await tapText(tester, 'Ver tudo');
      expect(app.location, AppRoutes.progressHistoryOf('supino'));
      expect(find.text('Histórico'), findsOneWidget);

      final dates = tester
          .widgetList<HistoryRow>(find.byType(HistoryRow))
          .map((r) => r.point.sessionId)
          .toList();
      expect(dates, ['s4', 's3', 's2', 's1', 's0']);
      expect(_recordSession(tester), 's2');
      expect(find.text('3×8 repetições'), findsNothing);
      expect(find.text('2×8 repetições'), findsNWidgets(2));

      await _back(tester);
      expect(app.location, AppRoutes.progress);
    });
  });
}
