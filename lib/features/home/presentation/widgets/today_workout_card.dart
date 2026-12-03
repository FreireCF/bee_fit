import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_button.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../../../core/design_system/widgets/bee_empty_state.dart';

/// Um número do treino de hoje (ex.: "10 min", "37 kcal").
class WorkoutStat {
  const WorkoutStat(this.icon, this.label);

  final IconData icon;
  final String label;
}

/// Card "Exercícios" da Home (spec §4.7): treino mais recente de hoje,
/// treino em andamento ou estado vazio.
class TodayWorkoutCard extends StatelessWidget {
  /// Treino de hoje: título, tipo e números.
  const TodayWorkoutCard({
    super.key,
    required String this.title,
    required String this.kind,
    required IconData this.icon,
    required this.stats,
    required this.onRegister,
  }) : inProgress = false,
       onContinue = null;

  /// Sessão de musculação em andamento.
  const TodayWorkoutCard.inProgress({
    super.key,
    required String this.title,
    required VoidCallback this.onContinue,
  }) : inProgress = true,
       kind = null,
       icon = null,
       stats = const [],
       onRegister = null;

  /// Nenhum treino hoje.
  const TodayWorkoutCard.empty({
    super.key,
    required VoidCallback this.onRegister,
  }) : inProgress = false,
       title = null,
       kind = null,
       icon = null,
       stats = const [],
       onContinue = null;

  final bool inProgress;
  final String? title;

  /// "Musculação" ou "Cardio".
  final String? kind;
  final IconData? icon;
  final List<WorkoutStat> stats;
  final VoidCallback? onRegister;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return BeeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Exercícios',
            style: AppTypography.cardTitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          if (title == null)
            BeeEmptyState(
              icon: Icons.fitness_center_rounded,
              title: 'Nenhum treino hoje',
              actionLabel: 'Registrar treino',
              onAction: onRegister,
            )
          else if (inProgress) ...[
            const SizedBox(height: AppSpacing.xl),
            _Headline(
              icon: Icons.timer_outlined,
              title: 'Treino em andamento',
              subtitle: title,
            ),
            const SizedBox(height: AppSpacing.xl),
            BeeButton(
              label: 'Continuar treino',
              icon: Icons.fitness_center_rounded,
              onPressed: onContinue,
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.xl),
            _Headline(
              icon: icon ?? Icons.fitness_center_rounded,
              title: title,
              subtitle: kind,
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.lg,
              runSpacing: AppSpacing.sm,
              children: [for (final s in stats) _StatPill(stat: s)],
            ),
            const SizedBox(height: AppSpacing.xl),
            BeeButton(
              label: 'Registrar treino',
              icon: Icons.fitness_center_rounded,
              variant: BeeButtonVariant.secondary,
              onPressed: onRegister,
            ),
          ],
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline({required this.icon, required this.title, this.subtitle});

  final IconData icon;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        children: [
          Container(
            width: AppSizes.thumbnailSm,
            height: AppSizes.thumbnailSm,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: AppRadius.mdAll,
            ),
            child: Icon(icon, size: AppSizes.iconMd, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.listTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardSubtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.stat});

  final WorkoutStat stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: AppRadius.pillAll,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(stat.icon, size: AppSizes.iconXs, color: AppColors.primary),
          const SizedBox(width: AppSpacing.xxs),
          Text(
            stat.label,
            style: AppTypography.chip.copyWith(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
