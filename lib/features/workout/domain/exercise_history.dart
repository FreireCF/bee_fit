import 'package:freezed_annotation/freezed_annotation.dart';

import 'personal_record_detector.dart';
import 'workout_session.dart';

part 'exercise_history.freezed.dart';

/// Resumo "Última vez": séries × reps da melhor série · carga máxima.
@freezed
abstract class LastTimeSummary with _$LastTimeSummary {
  const factory LastTimeSummary({
    required int sets,
    required int bestSetReps,
    required double maxWeightKg,
  }) = _LastTimeSummary;
}

/// Histórico de um exercício nas sessões finalizadas (spec §4.3, T14).
class ExerciseHistory {
  /// [sessions] contém o exercício; a ordem não importa.
  ExerciseHistory(this.exerciseId, Iterable<WorkoutSession> sessions)
    : sessions = [...sessions]
        ..sort((a, b) => b.startedAt.compareTo(a.startedAt));

  final String exerciseId;

  /// Mais recente primeiro.
  final List<WorkoutSession> sessions;

  SessionExercise? get _last {
    for (final s in sessions) {
      final e = s.exercise(exerciseId);
      if (e != null && e.sets.isNotEmpty) return e;
    }
    return null;
  }

  bool get isFirstTime => _last == null;

  /// Melhor série = maior carga; no empate, mais reps.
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

  /// "anterior N": a mesma série (mesmo índice) da última sessão.
  SetEntry? previousSet(int index) {
    final e = _last;
    if (e == null || index >= e.sets.length) return null;
    return e.sets[index];
  }

  /// Maior carga já registrada (badge de recorde), ou `null`.
  double? get bestWeight =>
      const PersonalRecordDetector().bestWeight(sessions, exerciseId);
}
