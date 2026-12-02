import 'workout_session.dart';

/// Recordes de carga (spec §4.3).
class PersonalRecordDetector {
  const PersonalRecordDetector();

  /// Maior carga já registrada no exercício, ou `null` sem histórico.
  double? bestWeight(Iterable<WorkoutSession> sessions, String exerciseId) {
    double? best;
    for (final session in sessions) {
      final e = session.exercise(exerciseId);
      if (e == null || e.sets.isEmpty) continue;
      final max = e.maxWeightKg;
      if (best == null || max > best) best = max;
    }
    return best;
  }

  /// Exercícios de [exercises] cuja carga máxima superou a de todas as
  /// sessões anteriores.
  ///
  /// Sem sessão anterior com o exercício, não há recorde (não há o que
  /// superar), e carga 0 (peso corporal) nunca é recorde.
  List<String> detect(
    List<SessionExercise> exercises,
    Map<String, List<WorkoutSession>> previousByExercise,
  ) {
    return [
      for (final e in exercises)
        if (_isRecord(e, previousByExercise[e.exerciseId] ?? const []))
          e.exerciseId,
    ];
  }

  bool _isRecord(SessionExercise exercise, List<WorkoutSession> previous) {
    final best = bestWeight(previous, exercise.exerciseId);
    final current = exercise.maxWeightKg;
    return best != null && current > 0 && current > best;
  }
}
