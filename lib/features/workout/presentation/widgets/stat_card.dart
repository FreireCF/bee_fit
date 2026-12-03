import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/exercise_progress_calculator.dart';
import '../workout_labels.dart';
import 'progress_chart.dart';

/// Card de estatística do Progresso (T18): valor da última sessão do
/// período, delta, seletor de período e gráfico.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.metric,
    required this.period,
    required this.onPeriodChanged,
    required this.stats,
    required this.now,
  });

  final ProgressMetric metric;
  final ProgressPeriod period;
  final ValueChanged<ProgressPeriod> onPeriodChanged;

  /// `null` quando o período não tem sessões.
  final ProgressStats? stats;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    return BeeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: s == null
                    ? Text(
                        'Nenhum treino neste período',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      )
                    : _Value(metric: metric, period: period, stats: s),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: AppSizes.periodSelectorWidth,
                child: BeeSegmentedControl<ProgressPeriod>(
                  options: WorkoutLabels.periods,
                  selected: period,
                  onChanged: onPeriodChanged,
                  size: BeeSegmentedSize.compact,
                ),
              ),
            ],
          ),
          if (s != null) ...[
            const SizedBox(height: AppSpacing.xl),
            ProgressChart(
              points: s.points,
              metric: metric,
              start: period.startFrom(now),
              end: now,
            ),
          ],
        ],
      ),
    );
  }
}

class _Value extends StatelessWidget {
  const _Value({
    required this.metric,
    required this.period,
    required this.stats,
  });

  final ProgressMetric metric;
  final ProgressPeriod period;
  final ProgressStats stats;

  @override
  Widget build(BuildContext context) {
    final positive = stats.delta >= 0;
    final color = positive ? AppColors.successText : AppColors.textSecondary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MergeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  WorkoutLabels.metricNumber(metric, stats.last),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bigNumber.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xxs),
              Text(
                WorkoutLabels.metricUnit(metric),
                style: AppTypography.bigNumberUnit.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        MergeSemantics(
          child: Row(
            children: [
              Icon(
                positive
                    ? Icons.trending_up_rounded
                    : Icons.trending_down_rounded,
                size: AppSizes.iconXs,
                color: color,
              ),
              const SizedBox(width: AppSpacing.xxs),
              Flexible(
                child: Text(
                  WorkoutLabels.delta(metric, stats.delta, period),
                  style: AppTypography.badge.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
