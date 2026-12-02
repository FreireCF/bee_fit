import 'active_session.dart';

/// Status do exercício na sessão (spec §4.3, decisão P12).
enum ExerciseStatus { pending, inProgress, done }

class SessionStatusResolver {
  const SessionStatusResolver();

  /// Pendente: 0 séries feitas. Concluído: todas as linhas da tabela
  /// feitas. Em andamento: o resto.
  ExerciseStatus statusOf(ActiveExercise exercise) {
    final done = exercise.doneCount;
    if (done == 0) return ExerciseStatus.pending;
    if (done >= exercise.sets.length) return ExerciseStatus.done;
    return ExerciseStatus.inProgress;
  }

  int doneExercises(ActiveSession session) =>
      session.exercises.where((e) => statusOf(e) == ExerciseStatus.done).length;
}
