import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_session.freezed.dart';

/// Série da sessão em andamento: valores digitados e se já foi feita.
@freezed
abstract class ActiveSet with _$ActiveSet {
  const ActiveSet._();

  const factory ActiveSet({
    int? reps,
    double? weightKg,
    @Default(false) bool done,
  }) = _ActiveSet;

  /// Reps ≥ 1 e carga ≥ 0 preenchidas (carga 0 = peso corporal).
  bool get isFilled => (reps ?? 0) >= 1 && weightKg != null && weightKg! >= 0;
}

/// Exercício dentro da sessão em andamento.
@freezed
abstract class ActiveExercise with _$ActiveExercise {
  const ActiveExercise._();

  const factory ActiveExercise({
    required String exerciseId,
    required List<ActiveSet> sets,
  }) = _ActiveExercise;

  int get doneCount => sets.where((s) => s.done).length;
}

/// Sessão de musculação em andamento (`estado/sessaoAtiva`, spec §10.1).
///
/// Só existe uma por usuário. É apagada ao finalizar ou descartar.
@freezed
abstract class ActiveSession with _$ActiveSession {
  const ActiveSession._();

  const factory ActiveSession({
    required DateTime startedAt,
    required List<String> groupIds,
    required List<ActiveExercise> exercises,

    /// Momento da última série marcada como feita (timer de descanso).
    DateTime? lastSetAt,
  }) = _ActiveSession;

  bool get hasAnyDoneSet => exercises.any((e) => e.doneCount > 0);

  /// Algum exercício ficou sem nenhuma série feita.
  bool get hasExerciseWithoutDoneSet => exercises.any((e) => e.doneCount == 0);

  int indexOf(String exerciseId) =>
      exercises.indexWhere((e) => e.exerciseId == exerciseId);

  ActiveExercise? exercise(String exerciseId) {
    final i = indexOf(exerciseId);
    return i < 0 ? null : exercises[i];
  }

  bool contains(String exerciseId) => indexOf(exerciseId) >= 0;
}
