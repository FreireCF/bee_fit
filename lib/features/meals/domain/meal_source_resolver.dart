import 'meal.dart';
import 'meal_item.dart';

/// Origem gravada na refeição (spec §4.2): `manual` se todos os itens são
/// manuais; senão, o tipo da última análise (foto ou texto).
class MealSourceResolver {
  const MealSourceResolver();

  /// [lastAnalysis]: `text` ou `photo` da última análise nesta edição;
  /// [previous]: a origem já gravada (edição), usada quando não houve
  /// análise nova.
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
