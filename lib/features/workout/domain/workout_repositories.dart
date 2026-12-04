import 'active_session.dart';
import 'cardio_entry.dart';
import 'catalog.dart';
import 'workout_session.dart';

abstract interface class CatalogRepository {
  Future<Catalog> load();
}

abstract interface class WorkoutRepository {
  Stream<ActiveSession?> watchActiveSession(String uid);

  Future<void> saveActiveSession(String uid, ActiveSession session);

  Future<void> deleteActiveSession(String uid);

  Future<WorkoutSession> finishSession(String uid, WorkoutSession session);

  Stream<List<WorkoutSession>> watchSessions(String uid);

  Future<List<WorkoutSession>> sessionsWithExercise(
    String uid,
    String exerciseId,
  );
}

abstract interface class CardioRepository {
  Future<CardioEntry> addCardio(String uid, CardioEntry entry);

  Stream<List<CardioEntry>> watchCardioBetween(
    String uid,
    DateTime start,
    DateTime end,
  );
}
