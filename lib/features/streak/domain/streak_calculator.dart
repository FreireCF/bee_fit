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

class StreakCalculator {
  const StreakCalculator();

  static const int windowDays = 400;

  Set<DateTime> activeDays(Iterable<DateTime> activityTimes) => {
    for (final t in activityTimes) _localDay(t),
  };

  int current(Iterable<DateTime> activityTimes, DateTime now) =>
      status(activityTimes, now).days;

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

  static DateTime _previousDay(DateTime d) =>
      DateTime(d.year, d.month, d.day - 1);
}
