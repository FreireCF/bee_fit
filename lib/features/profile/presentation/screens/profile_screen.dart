import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../streak/presentation/providers/streak_providers.dart';
import '../../../streak/presentation/widgets/streak_card.dart';
import '../../domain/user_profile.dart';
import '../providers/profile_providers.dart';
import '../widgets/calorie_goal_card.dart';
import '../widgets/profile_action_tile.dart';
import '../widgets/profile_header_card.dart';

/// T20: Perfil (spec §4.8). Raiz da aba Perfil.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(signOutControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: switch (profile) {
          AsyncValue(:final value?) => _ProfileContent(profile: value),
          AsyncValue(:final error?) => BeeErrorState(
            message: errorMessageOf(error),
            onRetry: () => ref.invalidate(userProfileProvider),
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _ProfileContent extends ConsumerWidget {
  const _ProfileContent({required this.profile});

  final UserProfile profile;

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await showBeeConfirmDialog(
      context,
      title: 'Sair da conta?',
      message: 'Você precisará entrar novamente para ver seus registros.',
      confirmLabel: 'Sair',
      destructive: true,
    );
    if (confirmed) {
      await ref.read(signOutControllerProvider.notifier).signOut();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signingOut = ref.watch(signOutControllerProvider).isLoading;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        const BeeScreenTitle(title: 'Seu perfil'),
        const SizedBox(height: AppSpacing.xxl),
        ProfileHeaderCard(profile: profile),
        const SizedBox(height: AppSpacing.xl),
        CalorieGoalCard(
          kcal: profile.effectiveCalorieGoal,
          isManual: profile.hasManualCalorieGoal,
        ),
        const SizedBox(height: AppSpacing.xl),
        const _StreakSection(),
        const SizedBox(height: AppSpacing.xl),
        BeeCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ProfileActionTile(
                icon: Icons.edit_outlined,
                label: 'Editar dados',
                onTap: () => context.push(AppRoutes.editProfile),
              ),
              const Divider(height: AppSizes.borderThin),
              ProfileActionTile(
                icon: Icons.notifications_none_rounded,
                label: 'Lembretes',
                onTap: () => context.push(AppRoutes.reminders),
              ),
              const Divider(height: AppSizes.borderThin),
              ProfileActionTile(
                icon: Icons.logout_rounded,
                label: 'Sair da conta',
                destructive: true,
                showChevron: false,
                onTap: signingOut ? null : () => _signOut(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Card "Sua sequência" com os estados de carregamento e erro.
class _StreakSection extends ConsumerWidget {
  const _StreakSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(currentStreakProvider)) {
      AsyncValue(:final value?) => StreakCard(days: value),
      AsyncValue(:final error?) => BeeCard(
        child: BeeErrorState(
          message: errorMessageOf(error),
          onRetry: () => retryCurrentStreak(ref),
        ),
      ),
      _ => const BeeCard(child: BeeLoading()),
    };
  }
}
