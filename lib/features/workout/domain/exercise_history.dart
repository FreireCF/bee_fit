import 'package:freezed_annotation/freezed_annotation.dart';

import 'personal_record_detector.dart';
import 'workout_session.dart';

part 'exercise_history.freezed.dart';

@freezed
abstract class LastTimeSummary with _$LastTimeSummary {
  const factory LastTimeSummary({
    required int sets,
    required int bestSetReps,
    required double maxWeightKg,
  }) = _LastTimeSummary;
}

class ExerciseHistory {
  ExerciseHistory(this.exerciseId, Iterable<WorkoutSession> sessions)
    : sessions = [...sessions]
        ..sort((a, b) => b.startedAt.compareTo(a.startedAt));

  final String exerciseId;

  final List<WorkoutSession> sessions;

  SessionExercise? get _last {
    for (final s in sessions) {
      final e = s.exercise(exerciseId);
      if (e != null && e.sets.isNotEmpty) return e;
    }
    return null;
  }

  bool get isFirstTime => _last == null;

  LastTimeSummary? get lastTime {
    final e = _last;
    if (e == null) return null;
    var best = e.sets.first;
    for (final s in e.sets.skip(1)) {
      if (s.weightKg > best.weightKg ||
          (s.weightKg == best.weightKg && s.reps > best.reps)) {
        best = s;
      }
    }
    return LastTimeSummary(
      sets: e.sets.length,
      bestSetReps: best.reps,
      maxWeightKg: e.maxWeightKg,
    );
  }

  SetEntry? previousSet(int index) {
    final e = _last;
    if (e == null || index >= e.sets.length) return null;
    return e.sets[index];
  }

  double? get bestWeight =>
      const PersonalRecordDetector().bestWeight(sessions, exerciseId);
}
