import 'active_session.dart';

enum ExerciseStatus { pending, inProgress, done }

class SessionStatusResolver {
  const SessionStatusResolver();

  ExerciseStatus statusOf(ActiveExercise exercise) {
    final done = exercise.doneCount;
    if (done == 0) return ExerciseStatus.pending;
    if (done >= exercise.sets.length) return ExerciseStatus.done;
    return ExerciseStatus.inProgress;
  }

  int doneExercises(ActiveSession session) =>
      session.exercises.where((e) => statusOf(e) == ExerciseStatus.done).length;
}
