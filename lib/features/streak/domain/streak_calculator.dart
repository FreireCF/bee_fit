/// Sequência atual e se hoje já foi cumprido.
class StreakStatus {
  const StreakStatus({required this.days, required this.todayDone});

  final int days;
  final bool todayDone;

  @override
  bool operator ==(Object other) =>
      other is StreakStatus &&
      other.days == days &&
      other.todayDone == todayDone;

  @override
  int get hashCode => Object.hash(days, todayDone);
}

/// Sequência de dias cumpridos (spec §4.6).
///
/// Dia cumprido = dia (fuso do aparelho) com ≥ 1 refeição, sessão
/// finalizada ou cardio. O valor é sempre calculado a partir dos registros,
/// nunca salvo como contador.
class StreakCalculator {
  const StreakCalculator();

  /// Quantos dias para trás são lidos para o cálculo.
  static const int windowDays = 400;

  /// Data local (00:00) de cada registro em [activityTimes].
  Set<DateTime> activeDays(Iterable<DateTime> activityTimes) => {
    for (final t in activityTimes) _localDay(t),
  };

  /// Sequência atual em [now], a partir dos horários dos registros.
  ///
  /// Se hoje foi cumprido, conta a partir de hoje; senão, a partir de ontem.
  /// Hoje sem registro não quebra a sequência.
  int current(Iterable<DateTime> activityTimes, DateTime now) =>
      status(activityTimes, now).days;

  /// Sequência atual e se hoje já tem registro.
  StreakStatus status(Iterable<DateTime> activityTimes, DateTime now) {
    final days = activeDays(activityTimes);
    final today = _localDay(now);
    final todayDone = days.contains(today);
    var cursor = todayDone ? today : _previousDay(today);
    var count = 0;
    while (days.contains(cursor)) {
      count++;
      cursor = _previousDay(cursor);
    }
    return StreakStatus(days: count, todayDone: todayDone);
  }

  static DateTime _localDay(DateTime t) {
    final local = t.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  // Dia de calendário anterior (seguro na troca de horário de verão).
  static DateTime _previousDay(DateTime d) =>
      DateTime(d.year, d.month, d.day - 1);
}
