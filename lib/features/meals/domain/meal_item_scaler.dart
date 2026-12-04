import 'meal_item.dart';

class MealItemScaler {
  const MealItemScaler();

  MealItem scale(MealItem original, double grams) {
    if (original.grams <= 0) return original.copyWith(grams: grams);
    final f = grams / original.grams;
    return original.copyWith(
      grams: grams,
      kcal: _round1(original.kcal * f),
      protein: _round1(original.protein * f),
      carbs: _round1(original.carbs * f),
      fat: _round1(original.fat * f),
    );
  }

  static double _round1(double v) => (v * 10).roundToDouble() / 10;
}
