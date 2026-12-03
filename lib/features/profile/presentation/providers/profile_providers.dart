import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_profile_repository.dart';
import '../../domain/calorie_goal_calculator.dart';
import '../../domain/macro_goal_calculator.dart';
import '../../domain/user_profile.dart';

// Provider público do repositório: outras features (ex.: o cadastro, que
// grava o perfil novo) usam este arquivo, nunca o `data/` do perfil.
export '../../data/firestore_profile_repository.dart'
    show profileRepositoryProvider;

part 'profile_providers.g.dart';

@Riverpod(keepAlive: true)
CalorieGoalCalculator calorieGoalCalculator(Ref ref) =>
    const CalorieGoalCalculator();

@Riverpod(keepAlive: true)
MacroGoalCalculator macroGoalCalculator(Ref ref) => const MacroGoalCalculator();

/// Perfil do usuário logado; `null` sem login ou sem documento de perfil.
///
/// Só é refeito quando o uid muda, então sair e entrar com outra conta
/// nunca mostra o perfil anterior (spec §9).
@Riverpod(keepAlive: true)
Stream<UserProfile?> userProfile(Ref ref) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(profileRepositoryProvider).watchProfile(uid);
}
