import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../../../core/utils/formatters.dart';

/// Card "Meta calórica atual" (T20, spec §4.8, §11.5).
class CalorieGoalCard extends StatelessWidget {
  const CalorieGoalCard({
    super.key,
    required this.kcal,
    required this.isManual,
  });

  final int kcal;

  /// A meta foi definida manualmente pelo usuário.
  final bool isManual;

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      child: Row(
        children: [
          Container(
            width: AppSizes.avatar,
            height: AppSizes.avatar,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_fire_department_rounded,
              size: AppSizes.iconMd,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.xl),
          Expanded(
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Meta calórica atual',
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
                        Formatters.integer(kcal),
                        style: AppTypography.bigNumber.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'kcal por dia',
                        style: AppTypography.bigNumberUnit.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  if (isManual) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        const Icon(
                          Icons.edit_rounded,
                          size: AppSizes.iconSm,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        Flexible(
                          child: Text(
                            'Definida manualmente',
                            style: AppTypography.caption.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
