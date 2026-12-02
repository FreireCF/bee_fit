import 'dart:async';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';
import 'package:bee_fit/features/workout/domain/workout_session.dart';

/// [WorkoutRepository] em memória para testes.
class FakeWorkoutRepository implements WorkoutRepository {
  FakeWorkoutRepository({ActiveSession? active, List<WorkoutSession>? sessions})
    : sessions = [...?sessions] {
    _active = active;
  }

  ActiveSession? _active;
  final List<WorkoutSession> sessions;
  final _changes = StreamController<ActiveSession?>.broadcast();
  final _sessionChanges = StreamController<void>.broadcast();
  int saves = 0;
  var _nextId = 1;

  /// Se definido, `watchActiveSession` emite este erro.
  AppException? watchError;

  ActiveSession? get active => _active;

  @override
  Stream<ActiveSession?> watchActiveSession(String uid) async* {
    final error = watchError;
    if (error != null) throw error;
    yield _active;
    yield* _changes.stream;
  }

  void _emit(ActiveSession? session) {
    _active = session;
    _changes.add(session);
  }

  @override
  Future<void> saveActiveSession(String uid, ActiveSession session) async {
    saves++;
    _emit(session);
  }

  @override
  Future<void> deleteActiveSession(String uid) async => _emit(null);

  @override
  Future<WorkoutSession> finishSession(
    String uid,
    WorkoutSession session,
  ) async {
    final saved = session.copyWith(id: 's${_nextId++}');
    sessions.add(saved);
    _sessionChanges.add(null);
    _emit(null);
    return saved;
  }

  /// Se definido, `watchSessions` emite este erro.
  AppException? sessionsError;

  List<WorkoutSession> get _newestFirst =>
      [...sessions]..sort((a, b) => b.startedAt.compareTo(a.startedAt));

  @override
  Stream<List<WorkoutSession>> watchSessions(String uid) async* {
    final error = sessionsError;
    if (error != null) throw error;
    yield _newestFirst;
    yield* _sessionChanges.stream.map((_) => _newestFirst);
  }

  @override
  Future<List<WorkoutSession>> sessionsWithExercise(
    String uid,
    String exerciseId,
  ) async =>
      sessions.where((s) => s.exerciseIds.contains(exerciseId)).toList()
        ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
}
