import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../domain/active_session.dart';
import '../domain/workout_repositories.dart';
import '../domain/workout_session.dart';
import 'dtos/session_dtos.dart';

part 'firestore_workout_repository.g.dart';

@Riverpod(keepAlive: true)
WorkoutRepository workoutRepository(Ref ref) =>
    FirestoreWorkoutRepository(FirebaseFirestore.instance);

/// Sessões em `users/{uid}/sessoes` e `users/{uid}/estado/sessaoAtiva`
/// (spec §10.1).
///
/// As gravações não esperam a confirmação do servidor: o Firestore aplica a
/// mudança no cache local na hora, e offline o `Future` só terminaria quando
/// a conexão voltasse, travando a tela. Falhas de gravação são logadas.
class FirestoreWorkoutRepository implements WorkoutRepository {
  FirestoreWorkoutRepository(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _firestore.collection('users').doc(uid);

  DocumentReference<Map<String, dynamic>> _active(String uid) =>
      _user(uid).collection('estado').doc('sessaoAtiva');

  CollectionReference<Map<String, dynamic>> _sessions(String uid) =>
      _user(uid).collection('sessoes');

  @override
  Stream<ActiveSession?> watchActiveSession(String uid) {
    return _active(uid)
        .snapshots()
        .map((snapshot) {
          final data = snapshot.data();
          return data == null
              ? null
              : ActiveSessionDto.fromJson(data).toEntity();
        })
        .handleError(
          (Object e, StackTrace st) =>
              throw FirebaseErrorMapper.fromError(e, st),
        );
  }

  @override
  Future<void> saveActiveSession(String uid, ActiveSession session) async {
    _commit(_active(uid).set(ActiveSessionDto.fromEntity(session).toJson()));
  }

  @override
  Future<void> deleteActiveSession(String uid) async {
    _commit(_active(uid).delete());
  }

  @override
  Future<WorkoutSession> finishSession(
    String uid,
    WorkoutSession session,
  ) async {
    final doc = _sessions(uid).doc();
    final batch = _firestore.batch()
      ..set(doc, WorkoutSessionDto.fromEntity(session).toJson())
      ..delete(_active(uid));
    _commit(batch.commit());
    return session.copyWith(id: doc.id);
  }

  @override
  Stream<List<WorkoutSession>> watchSessions(String uid) {
    // `orderBy` num único campo não precisa de índice composto.
    return _sessions(uid)
        .orderBy('inicio', descending: true)
        .snapshots()
        .map(
          (snapshot) => [
            for (final doc in snapshot.docs)
              WorkoutSessionDto.fromJson(doc.data()).toEntity(doc.id),
          ],
        )
        .handleError(
          (Object e, StackTrace st) =>
              throw FirebaseErrorMapper.fromError(e, st),
        );
  }

  @override
  Future<List<WorkoutSession>> sessionsWithExercise(
    String uid,
    String exerciseId,
  ) async {
    try {
      // Só `array-contains`, sem `orderBy`: dispensa índice composto.
      // A ordenação é feita aqui.
      final snapshot = await _sessions(uid)
          .where('exercicioIds', arrayContains: exerciseId)
          .get();
      final sessions = [
        for (final doc in snapshot.docs)
          WorkoutSessionDto.fromJson(doc.data()).toEntity(doc.id),
      ]..sort((a, b) => b.startedAt.compareTo(a.startedAt));
      return sessions;
    } catch (e, st) {
      throw FirebaseErrorMapper.fromError(e, st);
    }
  }

  void _commit(Future<void> write) {
    write.catchError((Object e, StackTrace st) {
      debugPrint('Falha ao gravar o treino: $e\n$st');
    });
  }
}
