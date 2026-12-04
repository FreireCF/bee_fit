import 'active_session.dart';
import 'catalog.dart';

class ActiveSessionEditor {
  const ActiveSessionEditor();

  static const int minSets = 1;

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

  String title(Catalog catalog, List<String> groupIds) =>
      groupIds.map((id) => catalog.groupById(id)?.name ?? id).join(' + ');

  List<Exercise> availableToAdd(Catalog catalog, ActiveSession session) => [
    for (final groupId in session.groupIds)
      for (final exercise in catalog.exercisesOf(groupId))
        if (!session.contains(exercise.id)) exercise,
  ];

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
