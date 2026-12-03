import 'package:bee_fit/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  test('números pt-BR', () {
    expect(Formatters.integer(1850), '1.850');
    expect(Formatters.decimal(72.5), '72,5');
    expect(Formatters.decimal(72), '72');
  });

  test('unidades', () {
    expect(Formatters.kg(62.5), '62,5 kg');
    expect(Formatters.kg(69), '69 kg');
    expect(Formatters.kcal(1850), '1.850 kcal');
    expect(Formatters.grams(150), '150 g');
    expect(Formatters.grams(12.5), '12,5 g');
    expect(Formatters.km(1), '1 km');
    expect(Formatters.km(2.5), '2,5 km');
    expect(Formatters.minutes(10), '10 min');
    expect(Formatters.heightCm(174), '1,74 m');
    expect(Formatters.heightCm(180), '1,80 m');
    expect(Formatters.age(28), '28 anos');
  });

  test('datas e horas', () {
    final d = DateTime(2026, 9, 28, 8, 40);
    expect(Formatters.date(d), '28/09/2026');
    expect(Formatters.longDate(DateTime(2026, 3, 2)), '2 de março de 2026');
    expect(Formatters.time(d), '08:40');
    expect(Formatters.shortDate(d), '28 set');
    expect(Formatters.shortDate(DateTime(2026, 5, 1)), '1 mai');
    expect(Formatters.shortMonth(d), 'Set');
    expect(Formatters.shortMonth(DateTime(2026, 3, 2)), 'Mar');
  });

  test('durações', () {
    expect(Formatters.duration(const Duration(minutes: 65)), '1h 05min');
    expect(Formatters.duration(const Duration(minutes: 45)), '45min');
    expect(Formatters.stopwatch(const Duration(seconds: 72)), '01:12');
    expect(Formatters.stopwatch(Duration.zero), '00:00');
    expect(
      Formatters.stopwatch(const Duration(hours: 1, minutes: 2, seconds: 3)),
      '1:02:03',
    );
    expect(Formatters.stopwatch(const Duration(seconds: -5)), '00:00');
  });
}
