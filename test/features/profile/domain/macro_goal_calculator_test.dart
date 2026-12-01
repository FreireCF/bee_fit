import 'package:bee_fit/features/profile/domain/macro_goal_calculator.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const calculator = MacroGoalCalculator();

  test('emagrecer: proteína 2,0 g/kg, gordura 25% e carbo no restante', () {
    expect(
      calculator.calculate(
        effectiveCalorieGoal: 2000,
        weightKg: 70,
        goal: Goal.loseWeight,
      ),
      const MacroGoals(proteinG: 140, carbsG: 235, fatG: 56),
    );
  });

  test('manter: proteína 1,6 g/kg', () {
    expect(
      calculator.calculate(
        effectiveCalorieGoal: 2000,
        weightKg: 70,
        goal: Goal.maintain,
      ),
      const MacroGoals(proteinG: 112, carbsG: 263, fatG: 56),
    );
  });

  test('ganhar massa: proteína 2,0 g/kg e peso decimal', () {
    expect(
      calculator.calculate(
        effectiveCalorieGoal: 2320,
        weightKg: 72.5,
        goal: Goal.gainMass,
      ),
      const MacroGoals(proteinG: 145, carbsG: 290, fatG: 64),
    );
  });

  test('carboidrato nunca fica negativo', () {
    expect(
      calculator
          .calculate(
            effectiveCalorieGoal: 1200,
            weightKg: 200,
            goal: Goal.gainMass,
          )
          .carbsG,
      0,
    );
  });
}
