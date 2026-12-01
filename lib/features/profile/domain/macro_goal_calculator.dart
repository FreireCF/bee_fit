import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'profile_enums.dart';

part 'macro_goal_calculator.freezed.dart';

/// Metas diárias de macronutrientes, em gramas inteiras.
@freezed
abstract class MacroGoals with _$MacroGoals {
  const factory MacroGoals({
    required int proteinG,
    required int carbsG,
    required int fatG,
  }) = _MacroGoals;
}

/// Metas de macros a partir da meta calórica efetiva (spec §4.1).
class MacroGoalCalculator {
  const MacroGoalCalculator();

  MacroGoals calculate({
    required int effectiveCalorieGoal,
    required double weightKg,
    required Goal goal,
  }) {
    final proteinPerKg = goal == Goal.maintain ? 1.6 : 2.0;
    final protein = weightKg * proteinPerKg;
    final fat = (effectiveCalorieGoal * 0.25) / 9;
    final carbs = math.max(
      0.0,
      (effectiveCalorieGoal - protein * 4 - fat * 9) / 4,
    );
    return MacroGoals(
      proteinG: protein.round(),
      carbsG: carbs.round(),
      fatG: fat.round(),
    );
  }
}
