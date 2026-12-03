import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/utils/formatters.dart';

/// Anel de um macronutriente na Home: "consumido / meta g" (spec §4.7).
class MacroRing extends StatelessWidget {
  const MacroRing({
    super.key,
    required this.label,
    required this.consumedG,
    required this.goalG,
    required this.color,
  });

  final String label;
  final double consumedG;
  final int goalG;

  /// Cor do anel. Use somente tokens de [AppColors].
  final Color color;

  @override
  Widget build(BuildContext context) {
    final progress = goalG <= 0 ? 0.0 : (consumedG / goalG).clamp(0.0, 1.0);
    final value =
        '${Formatters.decimal(consumedG)}g / ${Formatters.integer(goalG)}g';

    return Semantics(
      container: true,
      label:
          '$label: ${Formatters.grams(consumedG)} de '
          '${Formatters.grams(goalG)}',
      excludeSemantics: true,
      child: Column(
        children: [
          SizedBox.square(
            dimension: AppSizes.macroRing,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: AppSizes.macroRingStroke,
              strokeCap: StrokeCap.round,
              color: color,
              backgroundColor: AppColors.border,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.cardSubtitle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.listTitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
