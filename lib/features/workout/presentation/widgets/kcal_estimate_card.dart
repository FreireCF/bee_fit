import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';

/// Calorias estimadas do cardio, atualizadas enquanto o usuário preenche
/// (T17, spec §4.4).
class KcalEstimateCard extends StatelessWidget {
  const KcalEstimateCard({
    super.key,
    required this.kcal,
    required this.weightKg,
  });

  /// `null` enquanto faltam a modalidade ou a duração.
  final int? kcal;
  final double weightKg;

  @override
  Widget build(BuildContext context) {
    final value = kcal;
    return BeeCard(
      color: AppColors.primarySoft,
      child: Semantics(
        liveRegion: true,
        label: value == null
            ? 'Calorias estimadas: escolha a modalidade e a duração'
            : 'Calorias estimadas: ${Formatters.kcal(value)}',
        excludeSemantics: true,
        child: Row(
          children: [
            const Icon(
              Icons.local_fire_department_rounded,
              size: AppSizes.iconMd,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Calorias estimadas',
                    style: AppTypography.cardSubtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        value == null ? '—' : Formatters.integer(value),
                        style: AppTypography.bigNumber.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        'kcal',
                        style: AppTypography.bigNumberUnit.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Pelo MET da modalidade e o seu peso '
                    '(${Formatters.kg(weightKg)}).',
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
