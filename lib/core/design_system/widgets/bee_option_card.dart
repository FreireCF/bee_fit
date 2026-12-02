import 'package:flutter/material.dart';

import '../tokens/tokens.dart';
import 'bee_card.dart';

/// Cartão de escolha única: objetivo, nível de atividade, tipo de refeição
/// (spec §12.1). A seleção aparece na borda e no ícone de rádio.
class BeeOptionCard extends StatelessWidget {
  const BeeOptionCard({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon,
    this.direction = Axis.horizontal,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  /// [Axis.vertical]: cartão compacto (ícone em cima, título embaixo, sem o
  /// rádio), para linhas com rolagem horizontal (tipo de refeição). O pai
  /// define a largura.
  final Axis direction;

  @override
  Widget build(BuildContext context) {
    if (direction == Axis.vertical) return _buildVertical();
    return Semantics(
      inMutuallyExclusiveGroup: true,
      child: BeeCard(
        selected: selected,
        onTap: onTap,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: AppSizes.optionIconBox,
                height: AppSizes.optionIconBox,
                decoration: BoxDecoration(
                  color: selected ? AppColors.surface : AppColors.primarySoft,
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(
                  icon,
                  size: AppSizes.iconSm,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.listTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.cardSubtitle.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: AppSizes.iconMd,
              color: selected ? AppColors.primary : AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVertical() {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      button: true,
      child: BeeCard(
        selected: selected,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Container(
                width: AppSizes.optionIconBox,
                height: AppSizes.optionIconBox,
                decoration: BoxDecoration(
                  color: selected ? AppColors.surface : AppColors.primarySoft,
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(
                  icon,
                  size: AppSizes.iconSm,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            Text(
              title,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.chip.copyWith(
                color: selected ? AppColors.primary : AppColors.textPrimary,
                fontWeight: selected
                    ? AppTypography.badge.fontWeight
                    : AppTypography.chip.fontWeight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
