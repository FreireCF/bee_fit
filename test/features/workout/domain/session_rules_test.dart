import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/exercise_history.dart';
import 'package:bee_fit/features/workout/domain/personal_record_detector.dart';
import 'package:bee_fit/features/workout/domain/session_finisher.dart';
import 'package:bee_fit/features/workout/domain/session_status_resolver.dart';
import 'package:bee_fit/features/workout/domain/workout_session.dart';
import 'package:flutter_test/flutter_test.dart';

WorkoutSession _session(
  DateTime start,
  Map<String, List<SetEntry>> sets, {
  String id = '',
}) => WorkoutSession(
  id: id,
  startedAt: start,
  endedAt: start.add(const Duration(hours: 1)),
  groupIds: const ['peito'],
  exercises: [
    for (final e in sets.entries)
      SessionExercise(exerciseId: e.key, sets: e.value),
  ],
  totalVolume: 0,
  records: const [],
);

const _s = SetEntry.new;

void main() {
  group('SessionStatusResolver', () {
    const resolver = SessionStatusResolver();
    ActiveExercise ex(List<bool> done) => ActiveExercise(
      exerciseId: 'x',
      sets: [for (final d in done) ActiveSet(reps: 8, weightKg: 10, done: d)],
    );

    test('pendente, em andamento e concluído', () {
      expect(
        resolver.statusOf(ex([false, false, false])),
        ExerciseStatus.pending,
      );
      expect(
        resolver.statusOf(ex([true, false, false])),
        ExerciseStatus.inProgress,
      );
      expect(resolver.statusOf(ex([true, true, true])), ExerciseStatus.done);
    });

    test('concluído segue as linhas atuais da tabela (P12)', () {
      expect(resolver.statusOf(ex([true, true])), ExerciseStatus.done);
      expect(
        resolver.statusOf(ex([true, true, true, false])),
        ExerciseStatus.inProgress,
      );
    });

    test('conta os exercícios concluídos da sessão', () {
      final session = ActiveSession(
        startedAt: DateTime(2026),
        groupIds: const ['peito'],
        exercises: [
          ex([true]),
          ex([false]),
          ex([true, false]),
        ],
      );
      expect(resolver.doneExercises(session), 1);
    });
  });

  group('PersonalRecordDetector', () {
    const detector = PersonalRecordDetector();
    final previous = [
      _session(DateTime(2026, 11, 1), {
        'supino': [_s(reps: 8, weightKg: 60), _s(reps: 6, weightKg: 62.5)],
      }),
      _session(DateTime(2026, 11, 8), {
        'supino': [_s(reps: 8, weightKg: 60)],
      }),
    ];

    test('maior carga do histórico', () {
      expect(detector.bestWeight(previous, 'supino'), 62.5);
      expect(detector.bestWeight(previous, 'remada'), isNull);
    });

    test('recorde só quando supera todas as sessões anteriores', () {
      List<String> detect(double kg) => detector.detect(
        [
          SessionExercise(
            exerciseId: 'supino',
            sets: [_s(reps: 5, weightKg: kg)],
          ),
        ],
        {'supino': previous},
      );
      expect(detect(65), ['supino']);
      expect(detect(62.5), isEmpty, reason: 'igualar não é recorde');
      expect(detect(60), isEmpty);
    });

    test('primeira vez e peso corporal não são recorde', () {
      expect(
        detector.detect(
          [
            SessionExercise(
              exerciseId: 'remada',
              sets: [_s(reps: 8, weightKg: 50)],
            ),
          ],
          {'remada': const []},
        ),
        isEmpty,
      );
      expect(
        detector.detect(
          [
            SessionExercise(
              exerciseId: 'flexao',
              sets: [_s(reps: 20, weightKg: 0)],
            ),
          ],
          {
            'flexao': [
              _session(DateTime(2026, 11, 1), {
                'flexao': [_s(reps: 15, weightKg: 0)],
              }),
            ],
          },
        ),
        isEmpty,
      );
    });
  });

  group('ExerciseHistory', () {
    final older = _session(DateTime(2026, 11, 1), {
      'supino': [_s(reps: 10, weightKg: 70)],
    });
    final last = _session(DateTime(2026, 11, 8), {
      'supino': [
        _s(reps: 10, weightKg: 50),
        _s(reps: 8, weightKg: 62.5),
        _s(reps: 9, weightKg: 62.5),
      ],
    });

    test('"Última vez" vem da sessão mais recente: 3×9 · 62,5 kg', () {
      final history = ExerciseHistory('supino', [older, last]);
      expect(
        history.lastTime,
        const LastTimeSummary(sets: 3, bestSetReps: 9, maxWeightKg: 62.5),
      );
      expect(history.isFirstTime, isFalse);
    });

    test('"anterior" é a mesma série da última sessão', () {
      final history = ExerciseHistory('supino', [last, older]);
      expect(history.previousSet(0), _s(reps: 10, weightKg: 50));
      expect(history.previousSet(1), _s(reps: 8, weightKg: 62.5));
      expect(history.previousSet(3), isNull);
    });

    test('badge de recorde usa a maior carga de todo o histórico', () {
      expect(ExerciseHistory('supino', [older, last]).bestWeight, 70);
    });

    test('sem histórico: primeira vez', () {
      final history = ExerciseHistory('supino', const []);
      expect(history.isFirstTime, isTrue);
      expect(history.lastTime, isNull);
      expect(history.previousSet(0), isNull);
      expect(history.bestWeight, isNull);
    });
  });

  group('SessionFinisher', () {
    const finisher = SessionFinisher();
    final start = DateTime(2026, 12, 1, 18);
    final end = start.add(const Duration(minutes: 65));

    final active = ActiveSession(
      startedAt: start,
      groupIds: const ['peito', 'costas'],
      exercises: const [
        ActiveExercise(
          exerciseId: 'supino',
          sets: [
            ActiveSet(reps: 10, weightKg: 60, done: true),
            ActiveSet(reps: 8, weightKg: 65, done: true),
            ActiveSet(reps: 6, weightKg: 70),
          ],
        ),
        ActiveExercise(exerciseId: 'remada', sets: [ActiveSet(), ActiveSet()]),
        ActiveExercise(
          exerciseId: 'flexao',
          sets: [ActiveSet(reps: 20, weightKg: 0, done: true)],
        ),
      ],
    );

    test('grava só exercícios com série feita e só as séries feitas', () {
      final session = finisher.finish(
        session: active,
        now: end,
        previousByExercise: const {},
      );
      expect(session.exerciseIds, ['supino', 'flexao']);
      expect(session.exercise('supino')!.sets, [
        _s(reps: 10, weightKg: 60),
        _s(reps: 8, weightKg: 65),
      ]);
      expect(session.totalSets, 3);
      expect(session.duration, const Duration(minutes: 65));
      expect(session.groupIds, ['peito', 'costas']);
    });

    test('volume = Σ reps × kg das séries feitas', () {
      final session = finisher.finish(
        session: active,
        now: end,
        previousByExercise: const {},
      );
      expect(session.totalVolume, 10 * 60 + 8 * 65 + 20 * 0);
    });

    test('marca recordes', () {
      final session = finisher.finish(
        session: active,
        now: end,
        previousByExercise: {
          'supino': [
            _session(DateTime(2026, 11, 1), {
              'supino': [_s(reps: 8, weightKg: 62.5)],
            }),
          ],
        },
      );
      expect(session.records, ['supino']);
    });

    test('sem nenhuma série feita é bloqueado', () {
      expect(
        () => finisher.finish(
          session: active.copyWith(exercises: [active.exercises[1]]),
          now: end,
          previousByExercise: const {},
        ),
        throwsStateError,
      );
    });

    test('flags da sessão em andamento', () {
      expect(active.hasAnyDoneSet, isTrue);
      expect(active.hasExerciseWithoutDoneSet, isTrue);
    });
  });
}
