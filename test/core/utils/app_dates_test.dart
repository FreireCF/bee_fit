import 'package:bee_fit/core/utils/app_dates.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('início do dia e da semana (segunda)', () {
    expect(
      AppDates.startOfDay(DateTime(2026, 9, 28, 18, 5)),
      DateTime(2026, 9, 28),
    );
    // 28/09/2026 é segunda; 04/10 é domingo.
    expect(
      AppDates.startOfWeek(DateTime(2026, 9, 28, 10)),
      DateTime(2026, 9, 28),
    );
    expect(
      AppDates.startOfWeek(DateTime(2026, 10, 4, 23)),
      DateTime(2026, 9, 28),
    );
    expect(AppDates.startOfWeek(DateTime(2026, 10, 1)), DateTime(2026, 9, 28));
  });

  test('somar dias atravessa o mês', () {
    expect(AppDates.addDays(DateTime(2026, 9, 28), 7), DateTime(2026, 10, 5));
    expect(
      AppDates.addDays(DateTime(2026, 3, 1, 8, 30), -1),
      DateTime(2026, 2, 28, 8, 30),
    );
    expect(
      AppDates.isSameDay(DateTime(2026, 9, 28, 1), DateTime(2026, 9, 28, 23)),
      isTrue,
    );
  });

  test('data ISO da rota', () {
    expect(AppDates.parseIso('2026-09-03'), DateTime(2026, 9, 3));
    expect(AppDates.parseIso('2026-02-30'), isNull);
    expect(AppDates.parseIso('03/09/2026'), isNull);
    expect(AppDates.parseIso(null), isNull);
  });
}
