import 'package:bee_fit/features/profile/domain/calorie_goal_calculator.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const calculator = CalorieGoalCalculator();

  int calc({
    Sex sex = Sex.male,
    int age = 28,
    double weightKg = 72.5,
    int heightCm = 175,
    ActivityLevel level = ActivityLevel.sedentary,
    Goal goal = Goal.maintain,
  }) => calculator.calculate(
    sex: sex,
    age: age,
    weightKg: weightKg,
    heightCm: heightCm,
    activityLevel: level,
    goal: goal,
  );

  group('fatores de atividade (masculino, manter)', () {
    // TMB = 10×72,5 + 6,25×175 − 5×28 + 5 = 1683,75
    const expected = {
      ActivityLevel.sedentary: 2020, // 2020,5
      ActivityLevel.light: 2320, // 2315,16
      ActivityLevel.moderate: 2610, // 2609,81
      ActivityLevel.high: 2900, // 2904,47
      ActivityLevel.veryHigh: 3200, // 3199,13
    };
    expected.forEach((level, kcal) {
      test('${level.name} (×${level.factor}) → $kcal', () {
        expect(calc(level: level), kcal);
      });
    });
  });

  group('objetivos', () {
    test('masculino: emagrecer −500, manter 0, ganhar +300', () {
      expect(calc(goal: Goal.loseWeight), 1520);
      expect(calc(goal: Goal.maintain), 2020);
      expect(calc(goal: Goal.gainMass), 2320);
    });

    test('feminino usa −161 na TMB', () {
      // TMB = 1517,75 → GET 1821,3
      expect(calc(sex: Sex.female, goal: Goal.loseWeight), 1320);
      expect(calc(sex: Sex.female, goal: Goal.maintain), 1820);
      expect(calc(sex: Sex.female, goal: Goal.gainMass), 2120);
    });
  });

  group('piso', () {
    test('feminino nunca fica abaixo de 1200', () {
      // GET + ajuste = 746,8
      expect(
        calc(
          sex: Sex.female,
          age: 60,
          weightKg: 50,
          heightCm: 160,
          goal: Goal.loseWeight,
        ),
        CalorieGoalCalculator.femaleFloorKcal,
      );
    });

    test('masculino nunca fica abaixo de 1500', () {
      // GET + ajuste = 946
      expect(
        calc(age: 60, weightKg: 50, heightCm: 160, goal: Goal.loseWeight),
        CalorieGoalCalculator.maleFloorKcal,
      );
    });
  });

  group('arredondamento para múltiplo de 10', () {
    test('arredonda para o mais próximo (2315,16 → 2320; 2904,47 → 2900)', () {
      expect(calc(level: ActivityLevel.light), 2320);
      expect(calc(level: ActivityLevel.high), 2900);
    });

    test('sempre devolve múltiplo de 10', () {
      for (final level in ActivityLevel.values) {
        for (final goal in Goal.values) {
          for (final sex in Sex.values) {
            expect(calc(sex: sex, level: level, goal: goal) % 10, 0);
          }
        }
      }
    });
  });
}
