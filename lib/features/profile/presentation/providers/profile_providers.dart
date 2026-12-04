import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_profile_repository.dart';
import '../../domain/calorie_goal_calculator.dart';
import '../../domain/macro_goal_calculator.dart';
import '../../domain/user_profile.dart';

export '../../data/firestore_profile_repository.dart'
    show profileRepositoryProvider;

part 'profile_providers.g.dart';

@Riverpod(keepAlive: true)
CalorieGoalCalculator calorieGoalCalculator(Ref ref) =>
    const CalorieGoalCalculator();

@Riverpod(keepAlive: true)
MacroGoalCalculator macroGoalCalculator(Ref ref) => const MacroGoalCalculator();

@Riverpod(keepAlive: true)
Stream<UserProfile?> userProfile(Ref ref) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(profileRepositoryProvider).watchProfile(uid);
}
