import '../domain/active_session.dart';
import '../domain/catalog.dart';
import '../domain/exercise_history.dart';
import '../domain/exercise_progress_calculator.dart';
import '../domain/session_status_resolver.dart';
import '../../../core/utils/formatters.dart';

abstract final class WorkoutLabels {
  static String prescription(Exercise exercise, {int? sets}) {
    final count = sets ?? exercise.sets;
    final series = count == 1 ? '1 série' : '$count séries';
    final reps = exercise.toFailure || exercise.reps == null
        ? 'até a falha'
        : '${exercise.reps} reps';
    return '$series · $reps';
  }

  static String exerciseDetail(
    Exercise exercise,
    ActiveExercise active,
    ExerciseStatus status,
  ) {
    final total = active.sets.length;
    return switch (status) {
      ExerciseStatus.pending => prescription(exercise, sets: total),
      ExerciseStatus.inProgress =>
        'Série ${active.doneCount + 1} de $total · em andamento',
      ExerciseStatus.done => 'Concluído · $total de $total séries',
    };
  }

  static String lastTime(LastTimeSummary? summary) => summary == null
      ? 'Primeira vez'
      : '${summary.sets}×${summary.bestSetReps} · '
            '${Formatters.kg(summary.maxWeightKg)}';

  static String exerciseCount(int n) =>
      n == 1 ? '1 exercício' : '$n exercícios';

  static String modalityCount(int n) =>
      n == 1 ? '1 modalidade' : '$n modalidades';

  static const Map<ProgressMetric, String> metrics = {
    ProgressMetric.weight: 'Carga',
    ProgressMetric.reps: 'Repetições',
    ProgressMetric.volume: 'Volume',
  };

  static const Map<ProgressPeriod, String> periods = {
    ProgressPeriod.oneMonth: '1M',
    ProgressPeriod.threeMonths: '3M',
    ProgressPeriod.sixMonths: '6M',
  };

  static String metricNumber(ProgressMetric metric, double value) =>
      switch (metric) {
        ProgressMetric.weight => Formatters.decimal(value),
        ProgressMetric.reps ||
        ProgressMetric.volume => Formatters.integer(value),
      };

  static String metricUnit(ProgressMetric metric) =>
      metric == ProgressMetric.reps ? 'reps' : 'kg';

  static String delta(
    ProgressMetric metric,
    double delta,
    ProgressPeriod period,
  ) {
    final sign = delta >= 0 ? '+' : '';
    final months = period.months == 1 ? '1 mês' : '${period.months} meses';
    return '$sign${metricNumber(metric, delta)} ${metricUnit(metric)} '
        'em $months';
  }

  static String historySets(ExerciseSessionPoint point) =>
      '${point.sets}×${point.bestSetReps} '
      '${point.bestSetReps == 1 ? 'repetição' : 'repetições'}';
}
