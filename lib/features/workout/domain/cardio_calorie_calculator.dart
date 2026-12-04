class CardioCalorieCalculator {
  const CardioCalorieCalculator();

  static const int minDurationMin = 1;
  static const int maxDurationMin = 600;

  int estimate({
    required double met,
    required double weightKg,
    required int durationMin,
  }) => (met * weightKg * durationMin / 60).round();

  static bool isValidDuration(int minutes) =>
      minutes >= minDurationMin && minutes <= maxDurationMin;
}
