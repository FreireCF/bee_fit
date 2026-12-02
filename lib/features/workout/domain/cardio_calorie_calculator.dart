/// Estimativa de calorias do cardio pelo MET (spec §4.4).
class CardioCalorieCalculator {
  const CardioCalorieCalculator();

  /// Duração aceita, em minutos.
  static const int minDurationMin = 1;
  static const int maxDurationMin = 600;

  /// `arredondar(MET × pesoKg × duracaoMin / 60)`.
  int estimate({
    required double met,
    required double weightKg,
    required int durationMin,
  }) => (met * weightKg * durationMin / 60).round();

  static bool isValidDuration(int minutes) =>
      minutes >= minDurationMin && minutes <= maxDurationMin;
}
