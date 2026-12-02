import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_session.freezed.dart';

/// Série feita, gravada na sessão finalizada.
@freezed
abstract class SetEntry with _$SetEntry {
  const factory SetEntry({required int reps, required double weightKg}) =
      _SetEntry;
}

/// Exercício da sessão finalizada, só com as séries feitas.
@freezed
abstract class SessionExercise with _$SessionExercise {
  const SessionExercise._();

  const factory SessionExercise({
    required String exerciseId,
    required List<SetEntry> sets,
  }) = _SessionExercise;

  /// Maior carga do exercício nesta sessão.
  double get maxWeightKg =>
      sets.fold(0, (max, s) => s.weightKg > max ? s.weightKg : max);
}

/// Sessão de musculação finalizada (`sessoes/{id}`, spec §10.1).
@freezed
abstract class WorkoutSession with _$WorkoutSession {
  const WorkoutSession._();

  const factory WorkoutSession({
    /// Vazio antes de gravar; o repositório gera o id.
    @Default('') String id,
    required DateTime startedAt,
    required DateTime endedAt,
    required List<String> groupIds,
    required List<SessionExercise> exercises,
    required double totalVolume,

    /// Exercícios com recorde de carga nesta sessão.
    required List<String> records,
  }) = _WorkoutSession;

  Duration get duration => endedAt.difference(startedAt);

  int get totalSets => exercises.fold(0, (sum, e) => sum + e.sets.length);

  List<String> get exerciseIds => [for (final e in exercises) e.exerciseId];

  SessionExercise? exercise(String exerciseId) {
    for (final e in exercises) {
      if (e.exerciseId == exerciseId) return e;
    }
    return null;
  }
}
