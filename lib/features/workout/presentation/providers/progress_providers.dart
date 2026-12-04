import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_workout_repository.dart';
import '../../domain/exercise_progress_calculator.dart';
import '../../domain/workout_session.dart';

part 'progress_providers.g.dart';

@Riverpod(keepAlive: true)
ExerciseProgressCalculator exerciseProgressCalculator(Ref ref) =>
    const ExerciseProgressCalculator();

@riverpod
Stream<List<WorkoutSession>> finishedSessions(Ref ref) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(const []);
  return ref.watch(workoutRepositoryProvider).watchSessions(uid);
}

@riverpod
Future<List<String>> trainedExercises(Ref ref) async {
  final sessions = await ref.watch(finishedSessionsProvider.future);
  return ref
      .watch(exerciseProgressCalculatorProvider)
      .trainedExerciseIds(sessions);
}

class ExerciseProgress {
  const ExerciseProgress({required this.points, this.recordSessionId});

  final List<ExerciseSessionPoint> points;

  final String? recordSessionId;

  bool get isEmpty => points.isEmpty;
}

@riverpod
Future<ExerciseProgress> exerciseProgress(Ref ref, String exerciseId) async {
  final sessions = await ref.watch(finishedSessionsProvider.future);
  final calculator = ref.watch(exerciseProgressCalculatorProvider);
  final points = calculator.pointsOf(sessions, exerciseId);
  return ExerciseProgress(
    points: points,
    recordSessionId: calculator.recordSessionId(points),
  );
}
