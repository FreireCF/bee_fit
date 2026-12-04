import 'meal.dart';
import 'meal_item.dart';

class MealSourceResolver {
  const MealSourceResolver();

  MealSource resolve(
    List<MealItem> items, {
    MealSource? lastAnalysis,
    MealSource? previous,
  }) {
    if (items.every((i) => i.source == MealItemSource.manual)) {
      return MealSource.manual;
    }
    if (lastAnalysis != null && lastAnalysis != MealSource.manual) {
      return lastAnalysis;
    }
    if (previous != null && previous != MealSource.manual) return previous;
    return MealSource.text;
  }
}
