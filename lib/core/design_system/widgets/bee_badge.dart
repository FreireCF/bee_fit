import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

class BeeBadge extends StatelessWidget {
  const BeeBadge({
    super.key,
    required this.label,
    this.icon,
    this.color = AppColors.highlight,
    this.semanticLabel,
  });

  final String label;
  final IconData? icon;

  final Color color;

  final String? semanticLabel;

  Color get _foreground => color == AppColors.highlight
      ? AppColors.onHighlight
      : AppColors.onPrimary;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: AppRadius.pillAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppSizes.iconXs, color: _foreground),
              const SizedBox(width: AppSpacing.xxs),
            ],
            Text(
              label,
              style: AppTypography.badge.copyWith(color: _foreground),
            ),
          ],
        ),
      ),
    );
  }
}
