import 'package:intl/intl.dart';

/// Formatação pt-BR de números, datas e unidades (spec §11.7).
///
/// Todo número exibido na interface passa por aqui.
abstract final class Formatters {
  static const String _locale = 'pt_BR';

  static final NumberFormat _integer = NumberFormat('#,##0', _locale);
  static final NumberFormat _oneDecimal = NumberFormat('#,##0.#', _locale);
  static final NumberFormat _twoDecimals = NumberFormat('0.00', _locale);

  /// 1850 → "1.850"
  static String integer(num value) => _integer.format(value.round());

  /// 72.5 → "72,5" · 72.0 → "72"
  static String decimal(num value) => _oneDecimal.format(value);

  /// 62.5 → "62,5 kg"
  static String kg(num value) => '${decimal(value)} kg';

  /// 1850 → "1.850 kcal"
  static String kcal(num value) => '${integer(value)} kcal';

  /// 174 → "1,74 m"
  static String heightCm(int cm) => '${_twoDecimals.format(cm / 100)} m';

  /// 28 → "28 anos"
  static String age(int years) => years == 1 ? '1 ano' : '$years anos';

  /// "28/09/2026"
  static String date(DateTime d) => DateFormat('dd/MM/yyyy', _locale).format(d);

  /// "2 de março de 2026"
  static String longDate(DateTime d) =>
      DateFormat("d 'de' MMMM 'de' y", _locale).format(d);

  /// "08:40"
  static String time(DateTime d) => DateFormat('HH:mm', _locale).format(d);
}
