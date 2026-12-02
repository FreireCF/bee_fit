import 'active_session.dart';
import 'catalog.dart';
import 'workout_session.dart';

/// Catálogo de grupos, exercícios e cardio (somente leitura).
abstract interface class CatalogRepository {
  Future<Catalog> load();
}

/// Sessões de musculação do usuário (spec §10.1). Erros chegam como
/// `AppException`.
abstract interface class WorkoutRepository {
  /// Sessão em andamento, ou `null` se não houver.
  Stream<ActiveSession?> watchActiveSession(String uid);

  Future<void> saveActiveSession(String uid, ActiveSession session);

  Future<void> deleteActiveSession(String uid);

  /// Grava a sessão finalizada, apaga a sessão em andamento e devolve a
  /// sessão com o id gerado.
  Future<WorkoutSession> finishSession(String uid, WorkoutSession session);

  /// Sessões finalizadas que contêm o exercício, mais recente primeiro.
  Future<List<WorkoutSession>> sessionsWithExercise(
    String uid,
    String exerciseId,
  );
}
