import 'package:bee_fit/features/profile/domain/reminder_planner.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const planner = ReminderPlanner();
  const base = ReminderPlanner.baseBody;

  group('ReminderPlanner (spec §4.9)', () {
    test('hoje sem registro e antes do horário: 7 dias, a partir de hoje', () {
      final slots = planner.plan(
        now: DateTime(2026, 9, 28, 10),
        time: '18:00',
        streak: 0,
        todayDone: false,
      );
      expect(slots, hasLength(7));
      expect(slots.first.at, DateTime(2026, 9, 28, 18));
      expect(slots.last.at, DateTime(2026, 10, 4, 18));
      expect(slots.map((s) => s.id), [100, 101, 102, 103, 104, 105, 106]);
      expect(slots.every((s) => s.title == 'BeeFit'), isTrue);
    });

    test('pula hoje se hoje já foi cumprido', () {
      final slots = planner.plan(
        now: DateTime(2026, 9, 28, 10),
        time: '18:00',
        streak: 5,
        todayDone: true,
      );
      expect(slots, hasLength(6));
      expect(slots.first.at, DateTime(2026, 9, 29, 18));
      expect(slots.first.id, 101);
    });

    test('pula hoje se o horário já passou (inclusive o minuto exato)', () {
      final late = planner.plan(
        now: DateTime(2026, 9, 28, 18, 30),
        time: '18:00',
        streak: 0,
        todayDone: false,
      );
      expect(late.first.at, DateTime(2026, 9, 29, 18));

      final exact = planner.plan(
        now: DateTime(2026, 9, 28, 18),
        time: '18:00',
        streak: 0,
        todayDone: false,
      );
      expect(exact.first.at, DateTime(2026, 9, 29, 18));
    });

    test('vira o mês sem erro', () {
      final slots = planner.plan(
        now: DateTime(2026, 9, 30, 20),
        time: '07:30',
        streak: 0,
        todayDone: false,
      );
      expect(slots.first.at, DateTime(2026, 10, 1, 7, 30));
    });

    test('texto: acrescenta a sequência quando > 0', () {
      expect(ReminderPlanner.bodyFor(0), base);
      expect(ReminderPlanner.bodyFor(1), '$base Você está em 1 dia.');
      expect(ReminderPlanner.bodyFor(12), '$base Você está em 12 dias.');
    });

    test('hoje sem registro: hoje mostra a sequência; depois, sem número', () {
      final slots = planner.plan(
        now: DateTime(2026, 9, 28, 10),
        time: '18:00',
        streak: 4,
        todayDone: false,
      );
      expect(slots[0].body, '$base Você está em 4 dias.');
      expect(slots[1].body, base);
      expect(slots[6].body, base);
    });

    test('hoje cumprido: amanhã mostra a sequência; depois, sem número', () {
      final slots = planner.plan(
        now: DateTime(2026, 9, 28, 10),
        time: '18:00',
        streak: 5,
        todayDone: true,
      );
      expect(slots[0].body, '$base Você está em 5 dias.');
      expect(slots[1].body, base);
    });

    test('horário inválido: nada é agendado', () {
      expect(
        planner.plan(
          now: DateTime(2026, 9, 28, 10),
          time: '25:00',
          streak: 0,
          todayDone: false,
        ),
        isEmpty,
      );
    });

    test('parseTime e formatTime', () {
      expect(ReminderPlanner.parseTime('18:00'), (18, 0));
      expect(ReminderPlanner.parseTime('07:05'), (7, 5));
      expect(ReminderPlanner.parseTime('7:05'), isNull);
      expect(ReminderPlanner.parseTime('12:60'), isNull);
      expect(ReminderPlanner.formatTime(7, 5), '07:05');
    });
  });
}
