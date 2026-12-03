import 'package:bee_fit/features/streak/domain/streak_calculator.dart';
import 'package:bee_fit/features/streak/domain/streak_milestone.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StreakCalculator (spec §4.6)', () {
    const calc = StreakCalculator();
    final now = DateTime(2026, 9, 28, 10);

    test('sem registros: 0', () {
      expect(calc.current(const [], now), 0);
    });

    test('hoje com registro conta a partir de hoje', () {
      final times = [
        DateTime(2026, 9, 28, 8),
        DateTime(2026, 9, 27, 20),
        DateTime(2026, 9, 26, 12),
      ];
      expect(calc.current(times, now), 3);
    });

    test('hoje sem registro não quebra: conta a partir de ontem', () {
      final times = [DateTime(2026, 9, 27, 20), DateTime(2026, 9, 26, 12)];
      expect(calc.current(times, now), 2);
    });

    test('buraco ontem: hoje vale 1 e os dias antigos não contam', () {
      final times = [
        DateTime(2026, 9, 28, 8),
        DateTime(2026, 9, 26, 12),
        DateTime(2026, 9, 25, 12),
      ];
      expect(calc.current(times, now), 1);
    });

    test('sem registro hoje nem ontem: 0', () {
      final times = [DateTime(2026, 9, 26, 12), DateTime(2026, 9, 25, 12)];
      expect(calc.current(times, now), 0);
    });

    test('vários registros no mesmo dia contam uma vez', () {
      final times = [
        DateTime(2026, 9, 28, 7),
        DateTime(2026, 9, 28, 12),
        DateTime(2026, 9, 28, 21),
      ];
      expect(calc.current(times, now), 1);
    });

    test('virada de mês e de ano', () {
      final times = [
        DateTime(2026, 10, 1, 9),
        DateTime(2026, 9, 30, 9),
        DateTime(2026, 9, 29, 9),
      ];
      expect(calc.current(times, DateTime(2026, 10, 1, 22)), 3);

      final newYear = [
        DateTime(2027, 1, 1, 0, 30),
        DateTime(2026, 12, 31, 23, 59),
        DateTime(2026, 12, 30, 9),
      ];
      expect(calc.current(newYear, DateTime(2027, 1, 1, 8)), 3);
    });

    test('limites do dia: 00:00 e 23:59 são dias diferentes', () {
      final times = [DateTime(2026, 9, 28), DateTime(2026, 9, 27, 23, 59)];
      expect(calc.current(times, DateTime(2026, 9, 28, 0, 1)), 2);
    });

    test('status: hoje cumprido ou não', () {
      expect(
        calc.status([DateTime(2026, 9, 28, 8)], now),
        const StreakStatus(days: 1, todayDone: true),
      );
      expect(
        calc.status([DateTime(2026, 9, 27, 8)], now),
        const StreakStatus(days: 1, todayDone: false),
      );
    });

    test('fuso: horários em UTC contam no dia local do aparelho', () {
      final local = DateTime(2026, 9, 27, 23, 30);
      final utc = local.toUtc();
      expect(calc.activeDays([utc]), {DateTime(2026, 9, 27)});
      expect(calc.current([utc], DateTime(2026, 9, 28, 10)), 1);
    });

    test('atravessa a troca de horário de verão', () {
      final times = [
        for (var d = 0; d < 10; d++) DateTime(2026, 11, 8 - d, 12),
      ];
      expect(calc.current(times, DateTime(2026, 11, 8, 13)), 10);
    });
  });

  group('marcos (spec §4.6)', () {
    test('valores 7, 30 e 100', () {
      expect(StreakMilestone.values.map((m) => m.days), [7, 30, 100]);
    });

    test('0 dias: o primeiro é o próximo, os outros bloqueados', () {
      expect(milestoneStatuses(0), {
        StreakMilestone.beginner: MilestoneStatus.next,
        StreakMilestone.consistent: MilestoneStatus.locked,
        StreakMilestone.legend: MilestoneStatus.locked,
      });
    });

    test('12 dias: 7 conquistado, 30 próximo, 100 bloqueado', () {
      expect(milestoneStatuses(12), {
        StreakMilestone.beginner: MilestoneStatus.achieved,
        StreakMilestone.consistent: MilestoneStatus.next,
        StreakMilestone.legend: MilestoneStatus.locked,
      });
    });

    test('limites: exatamente 7 e 30 já contam como conquistados', () {
      expect(
        milestoneStatuses(7)[StreakMilestone.beginner],
        MilestoneStatus.achieved,
      );
      expect(
        milestoneStatuses(6)[StreakMilestone.beginner],
        MilestoneStatus.next,
      );
      expect(
        milestoneStatuses(30)[StreakMilestone.consistent],
        MilestoneStatus.achieved,
      );
    });

    test('100 dias: todos conquistados, nenhum próximo', () {
      expect(
        milestoneStatuses(100).values,
        everyElement(MilestoneStatus.achieved),
      );
    });
  });
}
