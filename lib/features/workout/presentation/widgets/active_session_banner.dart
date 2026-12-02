import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';

/// Banner "Treino em andamento · Continuar" no topo da T12 (spec §4.3).
class ActiveSessionBanner extends StatelessWidget {
  const ActiveSessionBanner({
    super.key,
    required this.title,
    required this.onContinue,
  });

  /// Título da sessão ("Peito + Costas").
  final String title;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      color: AppColors.primarySoft,
      onTap: onContinue,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.timer_outlined,
            size: AppSizes.iconMd,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Treino em andamento',
                  style: AppTypography.listTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.cardSubtitle.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Continuar',
            style: AppTypography.sectionLink.copyWith(color: AppColors.primary),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: AppSizes.iconSm,
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
