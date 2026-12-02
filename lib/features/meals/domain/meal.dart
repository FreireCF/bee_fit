import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal_item.dart';
import 'meal_type.dart';

part 'meal.freezed.dart';

/// Como a refeição foi registrada (spec §4.2).
enum MealSource { text, photo, manual }

/// Refeição (`users/{uid}/refeicoes/{id}`, spec §10.1).
@freezed
abstract class Meal with _$Meal {
  const Meal._();

  const factory Meal({
    /// Vazio antes de gravar; o repositório gera o id.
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
