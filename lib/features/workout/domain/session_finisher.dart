import 'active_session.dart';
import 'personal_record_detector.dart';
import 'workout_session.dart';

/// Converte a sessão em andamento na sessão finalizada (spec §4.3).
class SessionFinisher {
  const SessionFinisher([this._records = const PersonalRecordDetector()]);

  final PersonalRecordDetector _records;

  /// Grava só os exercícios com ≥ 1 série feita e só as séries feitas.
  ///
  /// [previousByExercise]: sessões finalizadas anteriores de cada exercício,
  /// usadas para detectar recordes. Lança [StateError] sem séries feitas.
  WorkoutSession finish({
    required ActiveSession session,
    required DateTime now,
    required Map<String, List<WorkoutSession>> previousByExercise,
  }) {
    if (!session.hasAnyDoneSet) {
      throw StateError('Nenhuma série feita');
    }
    final exercises = [
      for (final e in session.exercises)
        if (e.doneCount > 0)
          SessionExercise(
            exerciseId: e.exerciseId,
            sets: [
              for (final s in e.sets)
                if (s.done) SetEntry(reps: s.reps!, weightKg: s.weightKg!),
            ],
          ),
    ];
    return WorkoutSession(
      startedAt: session.startedAt,
      endedAt: now,
      groupIds: session.groupIds,
      exercises: exercises,
      totalVolume: volumeOf(exercises),
      records: _records.detect(exercises, previousByExercise),
    );
  }

  /// Σ reps × kg das séries feitas.
  static double volumeOf(List<SessionExercise> exercises) => exercises.fold(
    0,
    (sum, e) => sum + e.sets.fold(0.0, (s, set) => s + set.reps * set.weightKg),
  );
}
