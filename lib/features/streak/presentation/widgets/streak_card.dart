import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../domain/streak_milestone.dart';
import '../streak_labels.dart';
import 'milestone_row.dart';

/// Card "Sua sequência" do Perfil, com os marcos (spec §4.6, §11.5).
class StreakCard extends StatelessWidget {
  const StreakCard({super.key, required this.days});

  /// Sequência atual.
  final int days;

  @override
  Widget build(BuildContext context) {
    final statuses = milestoneStatuses(days);

    return BeeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppSizes.avatar,
                height: AppSizes.avatar,
                decoration: const BoxDecoration(
                  color: AppColors.highlight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  size: AppSizes.iconMd,
                  color: AppColors.onHighlight,
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sua sequência',
                        style: AppTypography.listTitle.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.end,
                        spacing: AppSpacing.xs,
                        children: [
                          Text(
                            '$days',
                            style: AppTypography.bigNumber.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            StreakLabels.unit(days),
                            style: AppTypography.bigNumberUnit.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        StreakLabels.message(days),
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const Divider(height: AppSizes.borderThin),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Marcos de conquista',
            style: AppTypography.sectionTitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          for (final m in StreakMilestone.values) ...[
            const SizedBox(height: AppSpacing.lg),
            MilestoneRow(milestone: m, status: statuses[m]!),
          ],
        ],
      ),
    );
  }
}
