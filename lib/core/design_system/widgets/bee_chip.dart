import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Chip de tag (músculos, modalidade) (spec §12.1).
class BeeChip extends StatelessWidget {
  const BeeChip({super.key, required this.label, this.selected, this.onTap});

  final String label;

  /// `null` = tag só de leitura.
  final bool? selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = selected ?? false;
    final chip = AnimatedContainer(
      duration: kThemeAnimationDuration,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primarySoft : AppColors.surfaceMuted,
        borderRadius: AppRadius.smAll,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.chip.copyWith(
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
        ),
      ),
    );

    if (onTap == null) return chip;
    return Semantics(
      button: true,
      selected: isSelected,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smAll,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.minTouchTarget),
          child: Center(widthFactor: 1, child: chip),
        ),
      ),
    );
  }
}
