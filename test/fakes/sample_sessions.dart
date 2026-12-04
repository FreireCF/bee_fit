import 'package:bee_fit/features/workout/domain/workout_session.dart';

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
