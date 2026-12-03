import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Badge amarelo da sequência: fogo + número de dias (spec §12.1).
class BeeStreakBadge extends StatelessWidget {
  const BeeStreakBadge({super.key, required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: days == 1 ? 'Sequência de 1 dia' : 'Sequência de $days dias',
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.iconButton),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: const BoxDecoration(
          color: AppColors.highlight,
          borderRadius: AppRadius.pillAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              size: AppSizes.iconSm,
              color: AppColors.onHighlight,
            ),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              '$days',
              style: AppTypography.listTitle.copyWith(
                color: AppColors.onHighlight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
