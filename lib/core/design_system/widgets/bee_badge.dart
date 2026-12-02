import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Badge de destaque, como o de recorde (spec §12.1).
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

  /// Fundo. Use somente tokens de [AppColors].
  final Color color;

  /// Texto completo para leitor de tela (ex.: "Recorde: 62,5 kg").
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
