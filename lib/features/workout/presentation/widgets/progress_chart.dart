import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/exercise_progress_calculator.dart';
import '../workout_labels.dart';

/// Gráfico de linha com área do Progresso (spec §4.5): um ponto por sessão
/// no período, com o último ponto destacado em amarelo.
class ProgressChart extends StatelessWidget {
  const ProgressChart({
    super.key,
    required this.points,
    required this.metric,
    required this.start,
    required this.end,
  });

  /// Pontos do período, do mais antigo ao mais recente.
  final List<ExerciseSessionPoint> points;
  final ProgressMetric metric;
  final DateTime start;
  final DateTime end;

  double _x(DateTime d) =>
      d.difference(start).inMinutes / Duration.minutesPerDay;

  @override
  Widget build(BuildContext context) {
    final values = [for (final p in points) p.valueOf(metric)];
    final axis = _Axis.fit(
      values.reduce(math.min),
      values.reduce(math.max),
      integer: metric != ProgressMetric.weight,
    );
    final minY = axis.min;
    final maxY = axis.max;
    final lastIndex = points.length - 1;
    final axisStyle = AppTypography.caption.copyWith(
      color: AppColors.textSecondary,
    );

    return Semantics(
      label:
          'Gráfico de ${WorkoutLabels.metrics[metric]!.toLowerCase()} '
          'com ${points.length} '
          '${points.length == 1 ? 'treino' : 'treinos'}',
      excludeSemantics: true,
      child: SizedBox(
        height: AppSizes.chartHeight,
        child: LineChart(
          LineChartData(
            minX: 0,
            maxX: math.max(1, _x(end)),
            minY: minY,
            maxY: maxY,
            lineTouchData: const LineTouchData(enabled: false),
            borderData: FlBorderData(show: false),
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: axis.step,
              getDrawingHorizontalLine: (_) => const FlLine(
                color: AppColors.border,
                strokeWidth: AppSizes.borderThin,
              ),
            ),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: AppSizes.chartAxisReserved,
                  interval: axis.step,
                  getTitlesWidget: (value, meta) => SideTitleWidget(
                    meta: meta,
                    child: Text(
                      WorkoutLabels.metricNumber(metric, value),
                      style: axisStyle,
                    ),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  reservedSize: AppSizes.iconMd,
                  getTitlesWidget: (value, meta) {
                    final day = DateUtils.addDaysToDate(start, value.round());
                    if (value != value.roundToDouble() || day.day != 1) {
                      return const SizedBox.shrink();
                    }
                    return SideTitleWidget(
                      meta: meta,
                      child: Text(Formatters.shortMonth(day), style: axisStyle),
                    );
                  },
                ),
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  for (var i = 0; i < points.length; i++)
                    FlSpot(_x(points[i].date), values[i]),
                ],
                color: AppColors.primary,
                barWidth: AppSizes.chartLine,
                isStrokeCapRound: true,
                belowBarData: BarAreaData(
                  show: true,
                  color: AppColors.chartArea,
                ),
                dotData: FlDotData(
                  getDotPainter: (spot, percent, bar, index) =>
                      index == lastIndex
                      ? FlDotCirclePainter(
                          radius: AppSizes.chartDotHighlight,
                          color: AppColors.highlight,
                          strokeWidth:
                              AppSizes.chartHalo - AppSizes.chartDotHighlight,
                          strokeColor: AppColors.chartHalo,
                        )
                      : FlDotCirclePainter(
                          radius: AppSizes.chartDot,
                          color: AppColors.surface,
                          strokeWidth: AppSizes.borderThick,
                          strokeColor: AppColors.primary,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Eixo Y com passos "redondos" (1, 2, 2,5 ou 5 × 10ⁿ), cerca de 3 faixas
/// e uma folga para os pontos não encostarem nas bordas.
class _Axis {
  const _Axis(this.min, this.max, this.step);

  factory _Axis.fit(double low, double high, {required bool integer}) {
    final range = high - low;
    var step = _niceStep(range > 0 ? range / 3 : math.max(high.abs() * 0.1, 1));
    if (integer) step = math.max(1, step.ceilToDouble());
    var min = (low / step).floor() * step;
    var max = (high / step).ceil() * step;
    if (high >= max) max += step;
    if (low <= min && min > 0) min -= step;
    return _Axis(math.max(0, min), max, step);
  }

  final double min;
  final double max;
  final double step;

  static double _niceStep(double raw) {
    final magnitude = math
        .pow(10, (math.log(raw) / math.ln10).floor())
        .toDouble();
    for (final m in const [1.0, 2.0, 2.5, 5.0, 10.0]) {
      if (m * magnitude >= raw) return m * magnitude;
    }
    return 10 * magnitude;
  }
}
