import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_item.freezed.dart';

/// De onde veio o item: estimativa da IA ou digitado pelo usuário.
enum MealItemSource { ai, manual }

/// Item de uma refeição, com os valores para as [grams] informadas.
@freezed
abstract class MealItem with _$MealItem {
  const factory MealItem({
    required String name,
    required double grams,
    required double kcal,
    required double protein,
    required double carbs,
    required double fat,
    required MealItemSource source,
  }) = _MealItem;
}

/// Soma de kcal e macros.
@freezed
abstract class NutritionTotals with _$NutritionTotals {
  const NutritionTotals._();

  const factory NutritionTotals({
    @Default(0) double kcal,
    @Default(0) double protein,
    @Default(0) double carbs,
    @Default(0) double fat,
  }) = _NutritionTotals;

  /// Totais = soma dos itens (spec §10.1).
  factory NutritionTotals.of(Iterable<MealItem> items) {
    var total = const NutritionTotals();
    for (final i in items) {
      total =
          total +
          NutritionTotals(
            kcal: i.kcal,
            protein: i.protein,
            carbs: i.carbs,
            fat: i.fat,
          );
    }
    return total;
  }

  NutritionTotals operator +(NutritionTotals o) => NutritionTotals(
    kcal: kcal + o.kcal,
    protein: protein + o.protein,
    carbs: carbs + o.carbs,
    fat: fat + o.fat,
  );
}
