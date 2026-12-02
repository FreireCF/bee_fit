/// Contas de calendário no fuso do aparelho.
abstract final class AppDates {
  /// 00:00 do dia de [d].
  static DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Segunda-feira 00:00 da semana de [d] (semana de segunda a domingo).
  static DateTime startOfWeek(DateTime d) =>
      DateTime(d.year, d.month, d.day - (d.weekday - DateTime.monday));

  /// Soma dias de calendário (seguro na troca de horário de verão).
  static DateTime addDays(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days, d.hour, d.minute);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// "aaaa-MM-dd" → data; inválida → `null`.
  static DateTime? parseIso(String? value) {
    if (value == null) return null;
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value);
    if (match == null) return null;
    final d = DateTime(
      int.parse(match[1]!),
      int.parse(match[2]!),
      int.parse(match[3]!),
    );
    return d.month == int.parse(match[2]!) ? d : null;
  }
}
