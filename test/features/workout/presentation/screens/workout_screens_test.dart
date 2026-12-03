import 'dart:async';

import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/widgets/widgets.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/workout/domain/catalog.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';
import 'package:bee_fit/features/workout/domain/workout_session.dart';
import 'package:bee_fit/features/workout/presentation/providers/workout_providers.dart';
import 'package:bee_fit/features/workout/presentation/widgets/set_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_workout_repository.dart';
import '../../../../fakes/sample_sessions.dart';
import '../../../../fakes/test_catalog.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

/// Catálogo que nunca termina de carregar.
class _PendingCatalog implements CatalogRepository {
  @override
  Future<Catalog> load() => Completer<Catalog>().future;
}

/// Catálogo que falha ao carregar.
class _BrokenCatalog implements CatalogRepository {
  @override
  Future<Catalog> load() async =>
      throw const UnknownException('Não foi possível carregar os exercícios.');
}

TestApp _loadingApp() => TestApp.signedIn(catalog: _PendingCatalog());

TestApp _app({bool doneSet = false, List<WorkoutSession>? history}) =>
    TestApp.signedIn(
      workouts: FakeWorkoutRepository(
        active: samplePeitoSession(doneSet: doneSet),
        sessions: history,
      ),
    );

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

void main() {
  group('T12 Treinos', () {
    testWidgets('mostra os grupos e Cardio; sem seleção não inicia', (
      tester,
    ) async {
      useSmallPhone(tester);
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.workouts);

      expect(find.text('Escolha os grupos musculares de hoje'), findsOneWidget);
      expect(find.text('Peito'), findsOneWidget);
      expect(find.text('3 exercícios'), findsOneWidget);
      expect(find.text('Cardio'), findsOneWidget);
      final start = tester.widget<BeeButton>(
        find.widgetWithText(BeeButton, 'Iniciar treino'),
      );
      expect(start.onPressed, isNull);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Peito + Costas cria a sessão com 2 seções', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.workouts);

      await tapText(tester, 'Costas');
      await tapText(tester, 'Peito');
      await tapText(tester, 'Iniciar treino');

      expect(app.location, AppRoutes.session);
      expect(app.workouts.active!.groupIds, ['peito', 'costas']);
      expect(find.text('Peito + Costas'), findsOneWidget);
      expect(find.widgetWithText(BeeSectionHeader, 'Peito'), findsOneWidget);
      expect(find.widgetWithText(BeeSectionHeader, 'Costas'), findsOneWidget);
    });

    testWidgets('com treino em andamento: banner e sem nova sessão', (
      tester,
    ) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.workouts);

      expect(find.text('Treino em andamento'), findsOneWidget);
      expect(find.text('Continuar treino'), findsOneWidget);
      expect(find.text('Iniciar treino'), findsNothing);

      // Os cartões ficam desabilitados.
      await tester.tap(find.text('Costas'));
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.workouts);

      await tapText(tester, 'Treino em andamento');
      expect(app.location, AppRoutes.session);
    });

    testWidgets('Cardio abre a T17', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.workouts);
      await tapText(tester, 'Cardio');
      expect(app.location, AppRoutes.cardio);
    });
  });

  group('T13 Sessão', () {
    testWidgets('carregando', (tester) async {
      final app = _loadingApp();
      await app.pump(tester, settle: false);
      app.router.go(AppRoutes.session);
      await tester.pump();
      await tester.pump();
      expect(find.byType(BeeLoading), findsOneWidget);
    });

    testWidgets('erro com Tentar novamente', (tester) async {
      final app = _app();
      app.workouts.watchError = const NetworkException();
      await app.pump(tester, start: AppRoutes.session);

      expect(find.byType(BeeErrorState), findsOneWidget);
      app.workouts.watchError = null;
      await tapText(tester, 'Tentar novamente');
      expect(find.text('Peito'), findsWidgets);
    });

    testWidgets('vazio: sem treino em andamento', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.session);
      expect(find.text('Nenhum treino em andamento'), findsOneWidget);
      await tapText(tester, 'Ir para Treinos');
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('dados: status de cada exercício', (tester) async {
      useSmallPhone(tester);
      final app = _app(doneSet: true);
      await app.pump(tester, start: AppRoutes.session);

      expect(find.text('0 de 3 concluídos'), findsOneWidget);
      expect(find.text('Série 2 de 3 · em andamento'), findsOneWidget);
      expect(find.text('3 séries · 10 reps'), findsOneWidget);
      expect(find.text('3 séries · até a falha'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('finalizar sem séries é bloqueado', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.session);
      await tapText(tester, 'Finalizar');

      expect(
        find.text('Registre ao menos uma série para finalizar'),
        findsOneWidget,
      );
      expect(app.location, AppRoutes.session);
      expect(app.workouts.active, isNotNull);
    });

    testWidgets('finalizar com incompletos confirma e mostra o Resumo', (
      tester,
    ) async {
      final app = _app(doneSet: true);
      await app.pump(tester, start: AppRoutes.workouts);
      await tapText(tester, 'Continuar treino');
      await tapText(tester, 'Finalizar');

      expect(
        find.text('Alguns exercícios não foram feitos. Finalizar mesmo assim?'),
        findsOneWidget,
      );
      await tapText(tester, 'Finalizar');

      expect(app.location, AppRoutes.sessionSummary);
      expect(find.text('Resumo do treino'), findsOneWidget);
      expect(find.text('Peito'), findsOneWidget);
      expect(find.text('1h 00min'), findsOneWidget, reason: '9:00 → 10:00');
      expect(find.text('600 kg'), findsOneWidget, reason: 'volume 10 × 60');
      expect(app.workouts.sessions.single.exerciseIds, ['supino']);
      expect(app.workouts.active, isNull);

      await tapText(tester, 'Concluir');
      expect(app.location, AppRoutes.workouts);
      expect(find.text('Treino em andamento'), findsNothing);
    });

    testWidgets('descartar confirma e volta para Treinos', (tester) async {
      final app = _app(doneSet: true);
      await app.pump(tester, start: AppRoutes.session);

      await tester.tap(find.byIcon(Icons.more_vert_rounded));
      await tester.pumpAndSettle();
      await tapText(tester, 'Descartar treino');
      expect(
        find.text('As séries registradas serão perdidas.'),
        findsOneWidget,
      );
      await tapText(tester, 'Descartar');

      expect(app.location, AppRoutes.workouts);
      expect(app.workouts.active, isNull);
    });

    testWidgets('voltar da T13 não perde a sessão', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.workouts);
      await tapText(tester, 'Continuar treino');
      await _back(tester);

      expect(app.location, AppRoutes.workouts);
      expect(find.text('Treino em andamento'), findsOneWidget);
      expect(app.workouts.active, isNotNull);
    });

    testWidgets('+ Exercício: lista só o que falta dos grupos da sessão', (
      tester,
    ) async {
      final session = samplePeitoSession();
      final app = TestApp.signedIn(
        workouts: FakeWorkoutRepository(
          active: session.copyWith(
            exercises: session.exercises
                .where((e) => e.exerciseId != 'crucifixo')
                .toList(),
          ),
        ),
      );
      await app.pump(tester, start: AppRoutes.session);

      await tapText(tester, 'Exercício');
      expect(find.text('Exercício crucifixo'), findsOneWidget);
      expect(find.text('Exercício puxada'), findsNothing, reason: 'Costas');

      await tapText(tester, 'Exercício crucifixo');
      expect(app.workouts.active!.contains('crucifixo'), isTrue);
      expect(find.text('Exercício crucifixo adicionado'), findsOneWidget);
      // Espera o SnackBar sumir de cima dos botões.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tapText(tester, 'Exercício');
      expect(
        find.text('Todos os exercícios destes grupos já estão no treino'),
        findsOneWidget,
      );
    });
  });

  group('T14 Registro de séries', () {
    final previous = WorkoutSession(
      id: 'antiga',
      startedAt: DateTime(2026, 9, 21, 9),
      endedAt: DateTime(2026, 9, 21, 10),
      groupIds: const ['peito'],
      exercises: const [
        SessionExercise(
          exerciseId: 'supino',
          sets: [
            SetEntry(reps: 8, weightKg: 60),
            SetEntry(reps: 8, weightKg: 62.5),
            SetEntry(reps: 7, weightKg: 62.5),
          ],
        ),
      ],
      totalVolume: 0,
      records: const [],
    );

    testWidgets('carregando', (tester) async {
      final app = _loadingApp();
      await app.pump(tester, settle: false);
      app.router.go(AppRoutes.exercise('supino'));
      await tester.pump();
      await tester.pump();
      expect(find.byType(BeeLoading), findsOneWidget);
    });

    testWidgets('erro com Tentar novamente', (tester) async {
      final app = _app();
      app.workouts.watchError = const NetworkException();
      await app.pump(tester, start: AppRoutes.exercise('supino'));
      expect(find.byType(BeeErrorState), findsOneWidget);
    });

    testWidgets('vazio: exercício fora do treino', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.exercise('puxada'));
      expect(
        find.text('Este exercício não está no treino em andamento'),
        findsOneWidget,
      );
    });

    testWidgets('dados: cabeçalho, primeira vez e 3 séries', (tester) async {
      useSmallPhone(tester);
      final app = _app();
      await app.pump(tester, start: AppRoutes.exercise('supino'));

      expect(find.text('Exercício supino'), findsOneWidget);
      expect(find.text('Peito · exercício 1 de 3'), findsOneWidget);
      expect(find.text('Primeira vez'), findsOneWidget);
      expect(find.byType(SetRow), findsNWidgets(3));
      expect(find.byType(BeeBadge), findsNothing, reason: 'sem histórico');
      expect(find.bySemanticsLabel('Descanso: 00:00'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('"Última vez", recorde e "anterior" vêm do histórico', (
      tester,
    ) async {
      final app = _app(history: [previous]);
      await app.pump(tester, start: AppRoutes.exercise('supino'));

      expect(find.text('3×8 · 62,5 kg'), findsOneWidget);
      expect(find.bySemanticsLabel('Recorde: 62,5 kg'), findsOneWidget);
      expect(find.text('anterior 8'), findsNWidgets(2));
      expect(find.text('anterior 60'), findsOneWidget);
      expect(find.text('anterior 7'), findsOneWidget);
    });

    testWidgets('marcar exige reps e carga; marcar reinicia o timer', (
      tester,
    ) async {
      final app = _app(doneSet: true);
      await app.pump(tester, start: AppRoutes.exercise('supino'));
      expect(find.bySemanticsLabel('Descanso: 55:00'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Marcar série 2 como feita'));
      await tester.pump();
      expect(
        find.text('Preencha reps e carga para marcar a série.'),
        findsOneWidget,
      );

      await tester.enterText(find.bySemanticsLabel('Reps da série 2'), '9');
      await tester.enterText(
        find.bySemanticsLabel('Carga em kg da série 2'),
        '62,5',
      );
      await tester.tap(find.bySemanticsLabel('Marcar série 2 como feita'));
      await tester.pumpAndSettle();

      final saved = app.workouts.active!.exercise('supino')!.sets[1];
      expect(saved.done, isTrue);
      expect(saved.reps, 9);
      expect(saved.weightKg, 62.5);
      expect(app.workouts.active!.lastSetAt, testNow);
      expect(find.bySemanticsLabel('Descanso: 00:00'), findsOneWidget);
      expect(find.bySemanticsLabel('Desmarcar série 2'), findsOneWidget);
    });

    testWidgets('adicionar série e remover deslizando', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.exercise('supino'));

      await tapText(tester, 'Adicionar série');
      expect(find.byType(SetRow), findsNWidgets(4));

      await tester.drag(find.byType(Dismissible).last, const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.byType(SetRow), findsNWidgets(3));
      expect(app.workouts.active!.exercise('supino')!.sets, hasLength(3));
    });

    testWidgets('séries persistem ao fechar e reabrir o app', (tester) async {
      final workouts = FakeWorkoutRepository(active: samplePeitoSession());
      final app = TestApp.signedIn(workouts: workouts);
      await app.pump(tester, start: AppRoutes.exercise('supino'));
      await tester.enterText(find.bySemanticsLabel('Reps da série 1'), '12');
      await tester.enterText(
        find.bySemanticsLabel('Carga em kg da série 1'),
        '40',
      );
      await tester.tap(find.bySemanticsLabel('Marcar série 1 como feita'));
      await tester.pumpAndSettle();

      // "Fecha" o app e abre de novo com o mesmo armazenamento.
      await tester.pumpWidget(const SizedBox());
      final reopened = TestApp.signedIn(workouts: workouts);
      await reopened.pump(tester, start: AppRoutes.exercise('supino'));

      expect(find.bySemanticsLabel('Desmarcar série 1'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('40'), findsOneWidget);
    });

    testWidgets('Ver instruções abre os passos', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.exercise('supino'));
      await tapText(tester, 'Ver instruções');
      expect(find.text('Passo 1'), findsOneWidget);
      expect(find.text('Passo 2'), findsOneWidget);
    });

    testWidgets('a barra mostra o exercício atual e os concluídos', (
      tester,
    ) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.exercise('crucifixo'));
      final bar = tester.widget<BeeSegmentedProgress>(
        find.byType(BeeSegmentedProgress),
      );
      expect(bar.segments, [
        SegmentState.pending,
        SegmentState.current,
        SegmentState.pending,
      ]);
    });
  });

  group('T16 Resumo', () {
    testWidgets('catálogo com erro: BeeErrorState, não o estado vazio', (
      tester,
    ) async {
      final app = TestApp.signedIn(catalog: _BrokenCatalog());
      await app.pump(tester, start: AppRoutes.workouts);
      app.container
          .read(lastFinishedSessionProvider.notifier)
          .set(
            sampleSession('s1', DateTime(2026, 9, 28, 7), {
              'supino': [(10, 60)],
            }),
          );
      app.router.go(AppRoutes.sessionSummary);
      await tester.pumpAndSettle();

      expect(
        find.text('Não foi possível carregar os exercícios.'),
        findsWidgets,
      );
      expect(find.text('Nenhum treino finalizado agora'), findsNothing);
    });
  });
}
