import 'package:bee_fit/features/workout/domain/workout_session.dart';

/// Sessão finalizada de exemplo: `exercises` mapeia id → séries (reps, kg).
WorkoutSession sampleSession(
  String id,
  DateTime startedAt,
  Map<String, List<(int, double)>> exercises,
) {
  final list = [
    for (final e in exercises.entries)
      SessionExercise(
        exerciseId: e.key,
        sets: [
          for (final (reps, kg) in e.value) SetEntry(reps: reps, weightKg: kg),
        ],
      ),
  ];
  return WorkoutSession(
    id: id,
    startedAt: startedAt,
    endedAt: startedAt.add(const Duration(hours: 1)),
    groupIds: const ['peito'],
    exercises: list,
    totalVolume: 0,
    records: const [],
  );
}

/// Histórico do supino usado nos testes do Progresso ("agora" = 28/09/2026):
/// - s0 01/05: dentro dos 6M, fora dos 3M (início 28/06);
/// - s2 20/08: recorde (62,5 kg, a primeira vez);
/// - s4 25/09: empata o recorde, mas não ganha o badge.
List<WorkoutSession> sampleSupinoHistory() => [
  sampleSession('s0', DateTime(2026, 5, 1, 9), {
    'supino': [(10, 40)],
  }),
  sampleSession('s1', DateTime(2026, 7, 10, 9), {
    'supino': [(10, 50), (8, 55)],
  }),
  sampleSession('s2', DateTime(2026, 8, 20, 9), {
    'supino': [(10, 60), (8, 62.5)],
  }),
  sampleSession('s3', DateTime(2026, 9, 10, 9), {
    'supino': [(12, 60), (10, 60)],
    'crucifixo': [(10, 20)],
  }),
  sampleSession('s4', DateTime(2026, 9, 25, 9), {
    'supino': [(10, 62.5)],
  }),
];
