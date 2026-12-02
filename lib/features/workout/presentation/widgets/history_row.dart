import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/exercise_progress_calculator.dart';
import '../workout_labels.dart';

/// Linha do histórico do exercício: data, carga máxima, séries × reps e o
/// badge "Recorde". Sem chevron (spec §4.5).
class HistoryRow extends StatelessWidget {
  const HistoryRow({super.key, required this.point, this.isRecord = false});

  final ExerciseSessionPoint point;
  final bool isRecord;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.minTouchTarget),
        child: Row(
          children: [
            SizedBox(
              width: AppSizes.historyDateWidth,
              child: Text(
                Formatters.shortDate(point.date),
                style: AppTypography.sectionLink.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Formatters.kg(point.maxWeightKg),
                    style: AppTypography.listTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    WorkoutLabels.historySets(point),
                    style: AppTypography.cardSubtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isRecord)
              const BeeBadge(
                label: 'Recorde',
                icon: Icons.emoji_events_rounded,
              ),
          ],
        ),
      ),
    );
  }
}
