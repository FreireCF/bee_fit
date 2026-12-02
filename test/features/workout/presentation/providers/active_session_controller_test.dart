import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/auth_providers.dart';
import 'package:bee_fit/features/workout/data/asset_catalog_repository.dart';
import 'package:bee_fit/features/workout/data/firestore_workout_repository.dart';
import 'package:bee_fit/features/workout/domain/workout_session.dart';
import 'package:bee_fit/features/workout/presentation/providers/active_session_controller.dart';
import 'package:bee_fit/features/workout/presentation/providers/workout_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_workout_repository.dart';
import '../../../../fakes/test_catalog.dart';

void main() {
  late FakeWorkoutRepository workouts;
  late ProviderContainer container;
  var now = DateTime(2026, 12, 1, 18);

  setUp(() async {
    now = DateTime(2026, 12, 1, 18);
    workouts = FakeWorkoutRepository();
    container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
        ),
        workoutRepositoryProvider.overrideWithValue(workouts),
        catalogRepositoryProvider.overrideWithValue(FakeCatalogRepository()),
        clockProvider.overrideWithValue(() => now),
      ],
      retry: (_, _) => null,
    );
    container.listen(activeSessionControllerProvider, (_, _) {});
    await container.read(authStateProvider.future);
    await container.read(activeSessionProvider.future);
  });

  ActiveSessionController controller() =>
      container.read(activeSessionControllerProvider.notifier);

  Future<void> fill(String id, int index, int reps, double kg) async {
    controller().updateSet(id, index, reps: reps, weightKg: kg);
  }

  test('iniciar Peito + Costas cria a sessão com 2 seções', () async {
    await controller().start({'peito', 'costas'});

    final session = workouts.active!;
    expect(session.groupIds, ['peito', 'costas']);
    expect(session.exercises, hasLength(5));
    expect(session.startedAt, now);
  });

  test('não inicia uma segunda sessão', () async {
    await controller().start({'peito'});
    await controller().start({'costas'});

    expect(
      container.read(activeSessionControllerProvider).error,
      isA<ValidationException>(),
    );
    expect(workouts.active!.groupIds, ['peito']);
  });

  test('digitar grava com atraso; marcar grava na hora', () async {
    await controller().start({'peito'});
    final savesAfterStart = workouts.saves;

    await fill('supino', 0, 10, 60);
    expect(workouts.saves, savesAfterStart, reason: 'ainda no atraso');
    expect(controller().current!.exercise('supino')!.sets[0].reps, 10);

    expect(controller().toggleSet('supino', 0), isTrue);
    expect(workouts.saves, savesAfterStart + 1);
    final saved = workouts.active!.exercise('supino')!.sets[0];
    expect(saved.done, isTrue);
    expect(saved.weightKg, 60);
    expect(workouts.active!.lastSetAt, now);
  });

  test('marcar sem reps ou carga é recusado', () async {
    await controller().start({'peito'});
    await fill('supino', 0, 10, 0);
    controller().updateSet('supino', 0, clearWeight: true);

    expect(controller().toggleSet('supino', 0), isFalse);
  });

  test('o atraso grava as reps digitadas', () async {
    await controller().start({'peito'});
    await fill('supino', 1, 8, 50);
    await Future<void>.delayed(
      ActiveSessionController.saveDelay + const Duration(milliseconds: 50),
    );
    expect(workouts.active!.exercise('supino')!.sets[1].reps, 8);
  });

  test('adicionar exercício e séries', () async {
    await controller().start({'peito'});
    final catalog = await container.read(catalogProvider.future);
    final editor = container.read(activeSessionEditorProvider);

    controller().removeSet('supino', 2);
    controller().addSet('crucifixo');
    expect(workouts.active!.exercise('supino')!.sets, hasLength(2));
    expect(workouts.active!.exercise('crucifixo')!.sets, hasLength(4));

    expect(editor.availableToAdd(catalog, workouts.active!), isEmpty);
    // Exercício de grupo fora da sessão é ignorado.
    controller().addExercise(catalog, catalog.exerciseById('puxada')!);
    expect(workouts.active!.contains('puxada'), isFalse);
  });

  test('finalizar sem séries feitas é bloqueado', () async {
    await controller().start({'peito'});
    expect(controller().finish, throwsA(isA<ValidationException>()));
    expect(workouts.active, isNotNull);
  });

  test('finalizar grava só as séries feitas, com recordes', () async {
    workouts.sessions.add(
      WorkoutSession(
        id: 'antiga',
        startedAt: DateTime(2026, 11, 20),
        endedAt: DateTime(2026, 11, 20, 1),
        groupIds: const ['peito'],
        exercises: const [
          SessionExercise(
            exerciseId: 'supino',
            sets: [SetEntry(reps: 8, weightKg: 60)],
          ),
        ],
        totalVolume: 480,
        records: const [],
      ),
    );
    await controller().start({'peito'});
    await fill('supino', 0, 8, 65);
    controller().toggleSet('supino', 0);
    await fill('supino', 1, 6, 70);

    now = now.add(const Duration(minutes: 50));
    final saved = await controller().finish();

    expect(saved, isNotNull);
    expect(saved!.id, isNotEmpty);
    expect(saved.exerciseIds, ['supino']);
    expect(saved.exercise('supino')!.sets, [
      const SetEntry(reps: 8, weightKg: 65),
    ]);
    expect(saved.totalVolume, 520);
    expect(saved.records, ['supino']);
    expect(saved.duration, const Duration(minutes: 50));
    expect(workouts.active, isNull, reason: 'sessão ativa apagada');
    expect(container.read(lastFinishedSessionProvider), saved);
  });

  test('descartar apaga a sessão', () async {
    await controller().start({'peito'});
    await fill('supino', 0, 8, 60);
    controller().toggleSet('supino', 0);

    await controller().discard();
    await pumpEventQueue();

    expect(workouts.active, isNull);
    expect(workouts.sessions, isEmpty);
    expect(controller().current, isNull);
  });
}
