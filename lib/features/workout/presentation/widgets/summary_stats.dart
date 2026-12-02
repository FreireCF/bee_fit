import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';

/// Um número do Resumo (T16): rótulo, valor e ícone.
class SummaryStat {
  const SummaryStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

/// Grade 2×N com os números do Resumo do treino.
class SummaryStats extends StatelessWidget {
  const SummaryStats({super.key, required this.stats});

  final List<SummaryStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - AppSpacing.lg) / 2;
        return Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.lg,
          children: [
            for (final s in stats)
              SizedBox(
                width: width,
                child: MergeSemantics(
                  child: BeeCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          s.icon,
                          size: AppSizes.iconMd,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          s.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.headerTitle.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          s.label,
                          style: AppTypography.cardSubtitle.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
