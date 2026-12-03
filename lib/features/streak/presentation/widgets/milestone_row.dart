import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../domain/streak_milestone.dart';
import '../streak_labels.dart';

/// Linha de um marco no card "Sua sequência" (spec §4.6).
class MilestoneRow extends StatelessWidget {
  const MilestoneRow({
    super.key,
    required this.milestone,
    required this.status,
  });

  final StreakMilestone milestone;
  final MilestoneStatus status;

  @override
  Widget build(BuildContext context) {
    final achieved = status == MilestoneStatus.achieved;
    final next = status == MilestoneStatus.next;
    final label = StreakLabels.status(milestone, status);

    return MergeSemantics(
      child: Row(
        children: [
          Container(
            width: AppSizes.milestoneCircle,
            height: AppSizes.milestoneCircle,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: achieved ? AppColors.highlight : AppColors.surfaceMuted,
              shape: BoxShape.circle,
              border: Border.all(
                color: achieved ? AppColors.highlight : AppColors.border,
                width: AppSizes.borderThin,
              ),
            ),
            child: achieved
                ? const Icon(
                    Icons.check_rounded,
                    size: AppSizes.iconSm,
                    color: AppColors.onHighlight,
                  )
                : Text(
                    '${milestone.days}',
                    style: AppTypography.badge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Text(
              StreakLabels.days(milestone.days),
              style: AppTypography.listTitle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            label,
            style: AppTypography.cardSubtitle.copyWith(
              color: next ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
