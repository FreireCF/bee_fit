import 'meal_type.dart';

class MealTypeResolver {
  const MealTypeResolver();

  MealType resolve(DateTime time) {
    final h = time.hour;
    if (h < 10) return MealType.breakfast;
    if (h < 15) return MealType.lunch;
    if (h < 18) return MealType.snack;
    return MealType.dinner;
  }
}
