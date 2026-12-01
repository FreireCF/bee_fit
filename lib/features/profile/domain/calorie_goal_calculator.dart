import 'dart:math' as math;

import 'profile_enums.dart';

/// Meta calórica diária pela fórmula de Mifflin-St Jeor (spec §4.1).
class CalorieGoalCalculator {
  const CalorieGoalCalculator();

  static const int femaleFloorKcal = 1200;
  static const int maleFloorKcal = 1500;

  /// Retorna a meta em kcal, arredondada para o múltiplo de 10 mais próximo.
  int calculate({
    required Sex sex,
    required int age,
    required double weightKg,
    required int heightCm,
    required ActivityLevel activityLevel,
    required Goal goal,
  }) {
    final sexOffset = switch (sex) {
      Sex.male => 5,
      Sex.female => -161,
    };
    final bmr = 10 * weightKg + 6.25 * heightCm - 5 * age + sexOffset;
    final tdee = bmr * activityLevel.factor;
    final adjustment = switch (goal) {
      Goal.loseWeight => -500,
      Goal.maintain => 0,
      Goal.gainMass => 300,
    };
    final floor = switch (sex) {
      Sex.female => femaleFloorKcal,
      Sex.male => maleFloorKcal,
    };
    final goalKcal = math.max(tdee + adjustment, floor.toDouble());
    return (goalKcal / 10).round() * 10;
  }
}
