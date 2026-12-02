import 'package:freezed_annotation/freezed_annotation.dart';

import 'workout_session.dart';

part 'exercise_progress_calculator.freezed.dart';

/// Métrica do gráfico de progresso (spec §4.5).
enum ProgressMetric { weight, reps, volume }

/// Período do gráfico, contado a partir de hoje.
enum ProgressPeriod {
  oneMonth(1),
  threeMonths(3),
  sixMonths(6);

  const ProgressPeriod(this.months);

  final int months;

  /// Primeiro dia (00:00) do período que termina em [now]. Em meses mais
  /// curtos, o dia é limitado ao último do mês (31/03 − 1M = 28/02).
  DateTime startFrom(DateTime now) {
    final lastDay = DateTime(now.year, now.month - months + 1, 0).day;
    final day = now.day > lastDay ? lastDay : now.day;
    return DateTime(now.year, now.month - months, day);
  }
}

/// Números de um exercício numa sessão finalizada.
@freezed
abstract class ExerciseSessionPoint with _$ExerciseSessionPoint {
  const ExerciseSessionPoint._();

  const factory ExerciseSessionPoint({
    required String sessionId,
    required DateTime date,

    /// Maior carga entre as séries.
    required double maxWeightKg,

    /// Maior número de reps numa série.
    required int maxReps,

    /// Σ reps × kg.
    required double volume,
    required int sets,

    /// Reps da melhor série (maior carga; no empate, mais reps).
    required int bestSetReps,
  }) = _ExerciseSessionPoint;

  double valueOf(ProgressMetric metric) => switch (metric) {
    ProgressMetric.weight => maxWeightKg,
    ProgressMetric.reps => maxReps.toDouble(),
    ProgressMetric.volume => volume,
  };
}

/// Resumo de uma métrica no período: valor da última sessão e delta.
@freezed
abstract class ProgressStats with _$ProgressStats {
  const factory ProgressStats({
    /// Pontos do período, do mais antigo ao mais recente.
    required List<ExerciseSessionPoint> points,

    /// Valor da última sessão do período.
    required double last,

    /// Último − primeiro do período.
    required double delta,
  }) = _ProgressStats;
}

/// Regras do Progresso por exercício (spec §4.5).
class ExerciseProgressCalculator {
  const ExerciseProgressCalculator();

  /// Um ponto por sessão com o exercício, mais recente primeiro.
  List<ExerciseSessionPoint> pointsOf(
    Iterable<WorkoutSession> sessions,
    String exerciseId,
  ) {
    final points = <ExerciseSessionPoint>[
      for (final session in sessions)
        if (session.exercise(exerciseId) case final e? when e.sets.isNotEmpty)
          _point(session, e),
    ]..sort((a, b) => b.date.compareTo(a.date));
    return points;
  }

  /// Valor da última sessão do período e o delta, ou `null` se o período
  /// não tem sessões.
  ProgressStats? stats(
    List<ExerciseSessionPoint> points,
    ProgressMetric metric,
    ProgressPeriod period,
    DateTime now,
  ) {
    final start = period.startFrom(now);
    final inPeriod = points.where((p) => !p.date.isBefore(start)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    if (inPeriod.isEmpty) return null;
    final first = inPeriod.first.valueOf(metric);
    final last = inPeriod.last.valueOf(metric);
    return ProgressStats(points: inPeriod, last: last, delta: last - first);
  }

  /// Sessão com a maior carga de todas (a primeira, no empate). Sem
  /// recorde quando a maior carga é 0 (peso corporal), como no T14.
  String? recordSessionId(List<ExerciseSessionPoint> points) {
    ExerciseSessionPoint? best;
    final oldestFirst = [...points]..sort((a, b) => a.date.compareTo(b.date));
    for (final p in oldestFirst) {
      if (best == null || p.maxWeightKg > best.maxWeightKg) best = p;
    }
    if (best == null || best.maxWeightKg <= 0) return null;
    return best.sessionId;
  }

  /// Exercícios com ≥ 1 sessão finalizada, do treinado mais recentemente
  /// ao mais antigo. Dentro da mesma sessão, na ordem do treino.
  List<String> trainedExerciseIds(Iterable<WorkoutSession> sessions) {
    final newestFirst = [...sessions]
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
    final ids = <String>{};
    for (final session in newestFirst) {
      for (final e in session.exercises) {
        if (e.sets.isNotEmpty) ids.add(e.exerciseId);
      }
    }
    return ids.toList();
  }

  ExerciseSessionPoint _point(WorkoutSession session, SessionExercise e) {
    var best = e.sets.first;
    var maxReps = 0;
    var volume = 0.0;
    for (final s in e.sets) {
      if (s.weightKg > best.weightKg ||
          (s.weightKg == best.weightKg && s.reps > best.reps)) {
        best = s;
      }
      if (s.reps > maxReps) maxReps = s.reps;
      volume += s.reps * s.weightKg;
    }
    return ExerciseSessionPoint(
      sessionId: session.id,
      date: session.startedAt,
      maxWeightKg: best.weightKg,
      maxReps: maxReps,
      volume: volume,
      sets: e.sets.length,
      bestSetReps: best.reps,
    );
  }
}
