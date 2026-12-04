import 'package:intl/intl.dart';

abstract final class Formatters {
  static const String _locale = 'pt_BR';

  static final NumberFormat _integer = NumberFormat('#,##0', _locale);
  static final NumberFormat _oneDecimal = NumberFormat('#,##0.#', _locale);
  static final NumberFormat _twoDecimals = NumberFormat('0.00', _locale);

  static String integer(num value) => _integer.format(value.round());

  static String decimal(num value) => _oneDecimal.format(value);

  static String kg(num value) => '${decimal(value)} kg';

  static String grams(num value) => '${decimal(value)} g';

  static String km(num value) => '${decimal(value)} km';

  static String minutes(int value) => '${integer(value)} min';

  static String kcal(num value) => '${integer(value)} kcal';

  static String heightCm(int cm) => '${_twoDecimals.format(cm / 100)} m';

  static String age(int years) => years == 1 ? '1 ano' : '$years anos';

  static String date(DateTime d) => DateFormat('dd/MM/yyyy', _locale).format(d);

  static String longDate(DateTime d) =>
      DateFormat("d 'de' MMMM 'de' y", _locale).format(d);

  static String shortDate(DateTime d) => '${d.day} ${_monthAbbr(d)}';

  static String shortMonth(DateTime d) {
    final m = _monthAbbr(d);
    return m.isEmpty ? m : '${m[0].toUpperCase()}${m.substring(1)}';
  }

  static String _monthAbbr(DateTime d) =>
      DateFormat('MMM', _locale).format(d).replaceAll('.', '').toLowerCase();

  static String time(DateTime d) => DateFormat('HH:mm', _locale).format(d);

  static String duration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    if (hours == 0) return '${minutes}min';
    return '${hours}h ${minutes.toString().padLeft(2, '0')}min';
  }

  static String stopwatch(Duration d) {
    final safe = d.isNegative ? Duration.zero : d;
    String two(int n) => n.toString().padLeft(2, '0');
    final mm = two(safe.inMinutes.remainder(60));
    final ss = two(safe.inSeconds.remainder(60));
    if (safe.inHours > 0) return '${safe.inHours}:$mm:$ss';
    return '$mm:$ss';
  }
}
