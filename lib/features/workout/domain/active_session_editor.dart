import 'active_session.dart';
import 'catalog.dart';

/// Regras de montagem e edição da sessão em andamento (spec §4.3).
///
/// Todas as operações são puras: recebem a sessão e devolvem uma nova.
class ActiveSessionEditor {
  const ActiveSessionEditor();

  /// Mínimo de linhas na tabela de séries de um exercício.
  static const int minSets = 1;

  /// Cria a sessão com todos os exercícios dos grupos escolhidos, na ordem
  /// do catálogo, agrupados por grupo (na ordem dos grupos do catálogo).
  ActiveSession create({
    required Catalog catalog,
    required Set<String> groupIds,
    required DateTime now,
  }) {
    if (groupIds.isEmpty) {
      throw ArgumentError.value(groupIds, 'groupIds', 'vazio');
    }
    final groups = catalog.sortedGroups
        .where((g) => groupIds.contains(g.id))
        .map((g) => g.id)
        .toList();
    return ActiveSession(
      startedAt: now,
      groupIds: groups,
      exercises: [
        for (final groupId in groups)
          for (final exercise in catalog.exercisesOf(groupId))
            _newExercise(exercise),
      ],
    );
  }

  /// "Peito + Costas".
  String title(Catalog catalog, List<String> groupIds) =>
      groupIds.map((id) => catalog.groupById(id)?.name ?? id).join(' + ');

  /// Exercícios dos grupos da sessão que ainda não estão nela (T15).
  List<Exercise> availableToAdd(Catalog catalog, ActiveSession session) => [
    for (final groupId in session.groupIds)
      for (final exercise in catalog.exercisesOf(groupId))
        if (!session.contains(exercise.id)) exercise,
  ];

  /// Acrescenta o exercício no fim da seção do grupo dele. Exercícios de
  /// grupos fora da sessão são ignorados.
  ActiveSession addExercise(
    Catalog catalog,
    ActiveSession session,
    Exercise exercise,
  ) {
    if (session.contains(exercise.id) ||
        !session.groupIds.contains(exercise.groupId)) {
      return session;
    }
    final list = [...session.exercises];
    var insertAt = list.lastIndexWhere(
      (e) => catalog.exerciseById(e.exerciseId)?.groupId == exercise.groupId,
    );
    if (insertAt < 0) {
      // Seção vazia: entra depois dos exercícios dos grupos anteriores.
      final order = session.groupIds;
      final groupPos = order.indexOf(exercise.groupId);
      insertAt = list.lastIndexWhere((e) {
        final g = catalog.exerciseById(e.exerciseId)?.groupId;
        return g != null && order.indexOf(g) < groupPos;
      });
    }
    list.insert(insertAt + 1, _newExercise(exercise));
    return session.copyWith(exercises: list);
  }

  /// Altera reps e/ou carga de uma série (não marca como feita).
  ActiveSession updateSet(
    ActiveSession session,
    String exerciseId,
    int index, {
    int? reps,
    double? weightKg,
    bool clearReps = false,
    bool clearWeight = false,
  }) {
    return _editSets(session, exerciseId, (sets) {
      final s = sets[index];
      sets[index] = s.copyWith(
        reps: clearReps ? null : (reps ?? s.reps),
        weightKg: clearWeight ? null : (weightKg ?? s.weightKg),
      );
    });
  }

  /// Marca ou desmarca a série. Marcar exige reps e carga preenchidas e
  /// reinicia o timer de descanso ([now]).
  ActiveSession toggleSet(
    ActiveSession session,
    String exerciseId,
    int index,
    DateTime now,
  ) {
    final exercise = session.exercise(exerciseId);
    if (exercise == null) return session;
    final set = exercise.sets[index];
    if (!set.done && !set.isFilled) {
      throw StateError('Série sem reps ou carga');
    }
    final edited = _editSets(session, exerciseId, (sets) {
      sets[index] = set.copyWith(done: !set.done);
    });
    return set.done ? edited : edited.copyWith(lastSetAt: now);
  }

  ActiveSession addSet(ActiveSession session, String exerciseId) =>
      _editSets(session, exerciseId, (sets) => sets.add(const ActiveSet()));

  /// Remove uma série ainda não feita, mantendo pelo menos [minSets].
  bool canRemoveSet(ActiveSession session, String exerciseId, int index) {
    final exercise = session.exercise(exerciseId);
    if (exercise == null) return false;
    return exercise.sets.length > minSets && !exercise.sets[index].done;
  }

  ActiveSession removeSet(ActiveSession session, String exerciseId, int index) {
    if (!canRemoveSet(session, exerciseId, index)) return session;
    return _editSets(session, exerciseId, (sets) => sets.removeAt(index));
  }

  ActiveExercise _newExercise(Exercise exercise) => ActiveExercise(
    exerciseId: exercise.id,
    sets: List.filled(exercise.sets, const ActiveSet()),
  );

  ActiveSession _editSets(
    ActiveSession session,
    String exerciseId,
    void Function(List<ActiveSet> sets) edit,
  ) {
    final i = session.indexOf(exerciseId);
    if (i < 0) return session;
    final exercises = [...session.exercises];
    final sets = [...exercises[i].sets];
    edit(sets);
    exercises[i] = exercises[i].copyWith(sets: sets);
    return session.copyWith(exercises: exercises);
  }
}
