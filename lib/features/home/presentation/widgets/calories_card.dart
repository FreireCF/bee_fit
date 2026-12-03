import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_button.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../../../core/utils/formatters.dart';
import 'macro_ring.dart';

/// Card "Calorias diárias" da Home (spec §4.7).
class CaloriesCard extends StatelessWidget {
  const CaloriesCard({
    super.key,
    required this.consumedKcal,
    required this.goalKcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.onAddMeal,
  });

  final double consumedKcal;
  final int goalKcal;

  /// Consumido e meta de cada macro, em gramas.
  final (double, int) protein;
  final (double, int) carbs;
  final (double, int) fat;

  final VoidCallback onAddMeal;

  @override
  Widget build(BuildContext context) {
    final progress = goalKcal <= 0
        ? 0.0
        : (consumedKcal / goalKcal).clamp(0.0, 1.0);
    final summary =
        '${Formatters.integer(consumedKcal)} de ${Formatters.kcal(goalKcal)}';

    return BeeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Calorias diárias',
            style: AppTypography.cardTitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: MacroRing(
                  label: 'Proteína',
                  consumedG: protein.$1,
                  goalG: protein.$2,
                  color: AppColors.primary,
                ),
              ),
              Expanded(
                child: MacroRing(
                  label: 'Carboidratos',
                  consumedG: carbs.$1,
                  goalG: carbs.$2,
                  color: AppColors.success,
                ),
              ),
              Expanded(
                child: MacroRing(
                  label: 'Gorduras',
                  consumedG: fat.$1,
                  goalG: fat.$2,
                  color: AppColors.highlight,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Semantics(
            label: 'Calorias: $summary',
            excludeSemantics: true,
            child: ClipRRect(
              borderRadius: AppRadius.pillAll,
              child: LinearProgressIndicator(
                value: progress,
                minHeight: AppSizes.progressBar,
                color: AppColors.primary,
                backgroundColor: AppColors.border,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            summary,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          BeeButton(
            label: 'Registrar refeição',
            icon: Icons.restaurant_rounded,
            onPressed: onAddMeal,
          ),
        ],
      ),
    );
  }
}
