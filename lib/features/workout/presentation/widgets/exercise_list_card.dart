import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../domain/session_status_resolver.dart';
import 'exercise_thumbnail.dart';

/// Cartão de exercício da T13: miniatura, nome, detalhe e status.
/// O status aparece também no ícone (check verde ou seta), não só na cor.
class ExerciseListCard extends StatelessWidget {
  const ExerciseListCard({
    super.key,
    required this.name,
    required this.detail,
    required this.status,
    required this.groupIcon,
    required this.onTap,
  });

  final String name;
  final String detail;
  final ExerciseStatus status;
  final String? groupIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final done = status == ExerciseStatus.done;
    final inProgress = status == ExerciseStatus.inProgress;

    return Semantics(
      label: '$name, $detail',
      button: onTap != null,
      excludeSemantics: true,
      child: BeeCard(
        onTap: onTap,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            ExerciseThumbnail(groupIcon: groupIcon),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.listTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    detail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardSubtitle.copyWith(
                      color: inProgress
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            if (done)
              Container(
                width: AppSizes.optionIconBox,
                height: AppSizes.optionIconBox,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: AppSizes.iconSm,
                  color: AppColors.onPrimary,
                ),
              )
            else
              const Icon(
                Icons.chevron_right_rounded,
                size: AppSizes.iconMd,
                color: AppColors.textTertiary,
              ),
          ],
        ),
      ),
    );
  }
}
