import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/meal.dart';
import '../meal_labels.dart';

/// Refeição na lista do Histórico (T07): tipo, hora, itens, total e lápis.
class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.onEdit});

  final Meal meal;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final typeName = MealLabels.types[meal.type]!;
    return BeeCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSizes.thumbnailSm,
            height: AppSizes.thumbnailSm,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: AppRadius.mdAll,
            ),
            child: Icon(
              MealLabels.typeIcons[meal.type],
              size: AppSizes.iconMd,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$typeName · ${Formatters.time(meal.dateTime)}',
                    style: AppTypography.listTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    MealLabels.itemNames(meal.items),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    MealLabels.total(meal.totals.kcal),
                    style: AppTypography.sectionLink.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          BeeIconButton(
            icon: Icons.edit_outlined,
            semanticLabel:
                'Editar $typeName das ${Formatters.time(meal.dateTime)}',
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}
