import 'package:bee_fit/features/workout/domain/cardio_calorie_calculator.dart';
import 'package:bee_fit/features/workout/domain/exercise_progress_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/sample_sessions.dart';

void main() {
  group('CardioCalorieCalculator', () {
    const calc = CardioCalorieCalculator();

    test('MET × peso × minutos / 60, arredondado', () {
      // 9,8 × 69 × 30 / 60 = 338,1
      expect(calc.estimate(met: 9.8, weightKg: 69, durationMin: 30), 338);
      // 7,5 × 70 × 1 / 60 = 8,75
      expect(calc.estimate(met: 7.5, weightKg: 70, durationMin: 1), 9);
      // 3,5 × 60 × 45 / 60 = 157,5 → 158
      expect(calc.estimate(met: 3.5, weightKg: 60, durationMin: 45), 158);
    });

    test('duração entre 1 e 600 minutos', () {
      expect(CardioCalorieCalculator.isValidDuration(0), isFalse);
      expect(CardioCalorieCalculator.isValidDuration(1), isTrue);
      expect(CardioCalorieCalculator.isValidDuration(600), isTrue);
      expect(CardioCalorieCalculator.isValidDuration(601), isFalse);
    });
  });

  group('ExerciseProgressCalculator', () {
    const calc = ExerciseProgressCalculator();
    final now = DateTime(2026, 9, 28, 10);
    final points = calc.pointsOf(sampleSupinoHistory(), 'supino');

    test('um ponto por sessão, mais recente primeiro', () {
      expect(points.map((p) => p.sessionId), ['s4', 's3', 's2', 's1', 's0']);
      expect(calc.pointsOf(sampleSupinoHistory(), 'crucifixo'), hasLength(1));
      expect(calc.pointsOf(sampleSupinoHistory(), 'remada'), isEmpty);
    });

    test('carga máx., reps máx., volume e melhor série por sessão', () {
      final s1 = points.firstWhere((p) => p.sessionId == 's1');
      expect(s1.maxWeightKg, 55);
      expect(s1.maxReps, 10);
      expect(s1.volume, 10 * 50 + 8 * 55);
      expect(s1.sets, 2);
      expect(s1.bestSetReps, 8);

      final s3 = points.firstWhere((p) => p.sessionId == 's3');
      expect(s3.maxWeightKg, 60);
      expect(s3.maxReps, 12);
      // Empate de carga: a melhor série é a de mais reps.
      expect(s3.bestSetReps, 12);
      expect(s3.valueOf(ProgressMetric.volume), 1320);
      expect(s3.valueOf(ProgressMetric.reps), 12);
      expect(s3.valueOf(ProgressMetric.weight), 60);
    });

    test('3M: último valor e delta (último − primeiro do período)', () {
      final stats = calc.stats(
        points,
        ProgressMetric.weight,
        ProgressPeriod.threeMonths,
        now,
      )!;
      expect(stats.points.map((p) => p.sessionId), ['s1', 's2', 's3', 's4']);
      expect(stats.last, 62.5);
      expect(stats.delta, 7.5);
    });

    test('1M e 6M mudam o recorte', () {
      final m1 = calc.stats(
        points,
        ProgressMetric.weight,
        ProgressPeriod.oneMonth,
        now,
      )!;
      expect(m1.points.map((p) => p.sessionId), ['s3', 's4']);
      expect(m1.delta, 2.5);

      final m6 = calc.stats(
        points,
        ProgressMetric.weight,
        ProgressPeriod.sixMonths,
        now,
      )!;
      expect(m6.points, hasLength(5));
      expect(m6.delta, 22.5);
    });

    test('delta negativo e métrica de volume', () {
      final volume = calc.stats(
        points,
        ProgressMetric.volume,
        ProgressPeriod.oneMonth,
        now,
      )!;
      expect(volume.last, 625);
      expect(volume.delta, 625 - 1320);
    });

    test('sem sessões no período → null', () {
      expect(
        calc.stats(
          points,
          ProgressMetric.weight,
          ProgressPeriod.oneMonth,
          DateTime(2027, 3, 1),
        ),
        isNull,
      );
      expect(
        calc.stats(
          const [],
          ProgressMetric.reps,
          ProgressPeriod.sixMonths,
          now,
        ),
        isNull,
      );
    });

    test('início do período: dia inteiro e fim de mês', () {
      expect(ProgressPeriod.threeMonths.startFrom(now), DateTime(2026, 6, 28));
      expect(
        ProgressPeriod.oneMonth.startFrom(DateTime(2026, 3, 31, 20)),
        DateTime(2026, 2, 28),
      );
      expect(
        ProgressPeriod.sixMonths.startFrom(DateTime(2026, 1, 15)),
        DateTime(2025, 7, 15),
      );
      // Sessão às 00:00 do primeiro dia entra no período.
      final edge = calc.pointsOf([
        sampleSession('e', DateTime(2026, 8, 28), {
          'supino': [(5, 10)],
        }),
      ], 'supino');
      expect(
        calc.stats(edge, ProgressMetric.weight, ProgressPeriod.oneMonth, now),
        isNotNull,
      );
    });

    test('recorde: maior carga de todas, a primeira no empate', () {
      expect(calc.recordSessionId(points), 's2');
      expect(calc.recordSessionId(const []), isNull);
    });

    test('peso corporal (carga 0) não tem recorde', () {
      final bodyweight = calc.pointsOf([
        sampleSession('a', DateTime(2026, 9, 1), {
          'flexao': [(15, 0)],
        }),
        sampleSession('b', DateTime(2026, 9, 2), {
          'flexao': [(20, 0)],
        }),
      ], 'flexao');
      expect(calc.recordSessionId(bodyweight), isNull);
    });

    test('exercícios treinados: o mais recente primeiro, sem repetir', () {
      expect(calc.trainedExerciseIds(sampleSupinoHistory()), [
        'supino',
        'crucifixo',
      ]);
      expect(calc.trainedExerciseIds(const []), isEmpty);
    });
  });
}
