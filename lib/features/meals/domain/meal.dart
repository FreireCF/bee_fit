import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal_item.dart';
import 'meal_type.dart';

part 'meal.freezed.dart';

enum MealSource { text, photo, manual }

@freezed
abstract class Meal with _$Meal {
  const Meal._();

  const factory Meal({
    @Default('') String id,
    required MealType type,
    required DateTime dateTime,
    required List<MealItem> items,
    required MealSource source,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Meal;

  NutritionTotals get totals => NutritionTotals.of(items);
}
