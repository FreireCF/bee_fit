import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_session.freezed.dart';

@freezed
abstract class ActiveSet with _$ActiveSet {
  const ActiveSet._();

  const factory ActiveSet({
    int? reps,
    double? weightKg,
    @Default(false) bool done,
  }) = _ActiveSet;

  bool get isFilled => (reps ?? 0) >= 1 && weightKg != null && weightKg! >= 0;
}

@freezed
abstract class ActiveExercise with _$ActiveExercise {
  const ActiveExercise._();

  const factory ActiveExercise({
    required String exerciseId,
    required List<ActiveSet> sets,
  }) = _ActiveExercise;

  int get doneCount => sets.where((s) => s.done).length;
}

@freezed
abstract class ActiveSession with _$ActiveSession {
  const ActiveSession._();

  const factory ActiveSession({
    required DateTime startedAt,
    required List<String> groupIds,
    required List<ActiveExercise> exercises,

    DateTime? lastSetAt,
  }) = _ActiveSession;

  bool get hasAnyDoneSet => exercises.any((e) => e.doneCount > 0);

  bool get hasExerciseWithoutDoneSet => exercises.any((e) => e.doneCount == 0);

  int indexOf(String exerciseId) =>
      exercises.indexWhere((e) => e.exerciseId == exerciseId);

  ActiveExercise? exercise(String exerciseId) {
    final i = indexOf(exerciseId);
    return i < 0 ? null : exercises[i];
  }

  bool contains(String exerciseId) => indexOf(exerciseId) >= 0;
}
