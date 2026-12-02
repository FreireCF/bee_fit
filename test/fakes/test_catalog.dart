import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/catalog.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';

Exercise _ex(String id, String group, {int sets = 3, int? reps = 10}) =>
    Exercise(
      id: id,
      name: 'Exercício $id',
      groupId: group,
      muscles: const ['Músculo'],
      sets: sets,
      reps: reps,
      toFailure: reps == null,
      instructions: const ['Passo 1', 'Passo 2'],
    );

/// Catálogo pequeno: Peito (3), Costas (2) e Abdômen (1, sem ícone).
final Catalog testCatalog = Catalog(
  groups: const [
    MuscleGroup(id: 'costas', name: 'Costas', order: 2),
    MuscleGroup(id: 'peito', name: 'Peito', order: 1),
    MuscleGroup(id: 'abdomen', name: 'Abdômen', order: 3),
  ],
  exercises: [
    _ex('supino', 'peito'),
    _ex('crucifixo', 'peito'),
    _ex('flexao', 'peito', reps: null),
    _ex('puxada', 'costas'),
    _ex('remada', 'costas'),
    _ex('prancha_like', 'abdomen'),
  ],
  cardio: const [CardioModality(id: 'corrida', name: 'Corrida', met: 9.8)],
);

class FakeCatalogRepository implements CatalogRepository {
  FakeCatalogRepository([Catalog? catalog]) : catalog = catalog ?? testCatalog;

  final Catalog catalog;

  @override
  Future<Catalog> load() async => catalog;
}

/// Sessão de Peito em andamento; com [doneSet], a 1ª série do supino feita.
ActiveSession samplePeitoSession({bool doneSet = false, DateTime? at}) {
  final start = at ?? DateTime(2026, 9, 28, 9);
  return ActiveSession(
    startedAt: start,
    groupIds: const ['peito'],
    exercises: [
      ActiveExercise(
        exerciseId: 'supino',
        sets: [
          ActiveSet(
            reps: doneSet ? 10 : null,
            weightKg: doneSet ? 60 : null,
            done: doneSet,
          ),
          const ActiveSet(),
          const ActiveSet(),
        ],
      ),
      const ActiveExercise(
        exerciseId: 'crucifixo',
        sets: [ActiveSet(), ActiveSet(), ActiveSet()],
      ),
      const ActiveExercise(
        exerciseId: 'flexao',
        sets: [ActiveSet(), ActiveSet(), ActiveSet()],
      ),
    ],
    lastSetAt: doneSet ? start.add(const Duration(minutes: 5)) : null,
  );
}
