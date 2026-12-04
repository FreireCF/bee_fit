import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/asset_catalog_repository.dart';
import '../../data/firestore_workout_repository.dart';
import '../../domain/active_session.dart';
import '../../domain/active_session_editor.dart';
import '../../domain/catalog.dart';
import '../../domain/exercise_history.dart';
import '../../domain/session_finisher.dart';
import '../../domain/session_status_resolver.dart';
import '../../domain/workout_session.dart';

part 'workout_providers.g.dart';

@Riverpod(keepAlive: true)
ActiveSessionEditor activeSessionEditor(Ref ref) => const ActiveSessionEditor();

@Riverpod(keepAlive: true)
SessionStatusResolver sessionStatusResolver(Ref ref) =>
    const SessionStatusResolver();

@Riverpod(keepAlive: true)
SessionFinisher sessionFinisher(Ref ref) => const SessionFinisher();

@Riverpod(keepAlive: true)
Future<Catalog> catalog(Ref ref) => ref.watch(catalogRepositoryProvider).load();

@Riverpod(keepAlive: true)
Stream<ActiveSession?> activeSession(Ref ref) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(workoutRepositoryProvider).watchActiveSession(uid);
}

@riverpod
Future<ExerciseHistory> exerciseHistory(Ref ref, String exerciseId) async {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return ExerciseHistory(exerciseId, const []);
  final sessions = await ref
      .watch(workoutRepositoryProvider)
      .sessionsWithExercise(uid, exerciseId);
  return ExerciseHistory(exerciseId, sessions);
}

@Riverpod(keepAlive: true)
class LastFinishedSession extends _$LastFinishedSession {
  @override
  WorkoutSession? build() {
    ref.watch(authStateProvider.select((auth) => auth.value?.uid));
    return null;
  }

  void set(WorkoutSession session) => state = session;
}
