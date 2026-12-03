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

  /// 150 → "150 g" · 12.5 → "12,5 g"
  static String grams(num value) => '${decimal(value)} g';

  /// 1.5 → "1,5 km"
  static String km(num value) => '${decimal(value)} km';

  /// 10 → "10 min" (duração do cardio)
  static String minutes(int value) => '${integer(value)} min';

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

  /// "28 set"
  static String shortDate(DateTime d) => '${d.day} ${_monthAbbr(d)}';

  /// "Set"
  static String shortMonth(DateTime d) {
    final m = _monthAbbr(d);
    return m.isEmpty ? m : '${m[0].toUpperCase()}${m.substring(1)}';
  }

  static String _monthAbbr(DateTime d) =>
      DateFormat('MMM', _locale).format(d).replaceAll('.', '').toLowerCase();

  /// "08:40"
  static String time(DateTime d) => DateFormat('HH:mm', _locale).format(d);

  /// 65 min → "1h 05min" · 45 min → "45min"
  static String duration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    if (hours == 0) return '${minutes}min';
    return '${hours}h ${minutes.toString().padLeft(2, '0')}min';
  }

  /// Cronômetro: 72 s → "01:12" · 1 h 2 min 3 s → "1:02:03"
  static String stopwatch(Duration d) {
    final safe = d.isNegative ? Duration.zero : d;
    String two(int n) => n.toString().padLeft(2, '0');
    final mm = two(safe.inMinutes.remainder(60));
    final ss = two(safe.inSeconds.remainder(60));
    if (safe.inHours > 0) return '${safe.inHours}:$mm:$ss';
    return '$mm:$ss';
  }
}
