import 'package:flutter/material.dart';

import '../../../core/utils/formatters.dart';
import '../domain/meal_item.dart';
import '../domain/meal_type.dart';

/// Textos e ícones de interface das refeições (spec §4.2).
abstract final class MealLabels {
  static const Map<MealType, String> types = {
    MealType.breakfast: 'Café da manhã',
    MealType.lunch: 'Almoço',
    MealType.snack: 'Lanche',
    MealType.dinner: 'Jantar',
    MealType.other: 'Outros',
  };

  static const Map<MealType, IconData> typeIcons = {
    MealType.breakfast: Icons.free_breakfast_rounded,
    MealType.lunch: Icons.lunch_dining_rounded,
    MealType.snack: Icons.bakery_dining_rounded,
    MealType.dinner: Icons.dinner_dining_rounded,
    MealType.other: Icons.restaurant_rounded,
  };

  /// Letras da faixa da semana, de segunda a domingo.
  static const List<String> weekDays = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

  /// Nomes completos, para o leitor de tela.
  static const List<String> weekDayNames = [
    'segunda',
    'terça',
    'quarta',
    'quinta',
    'sexta',
    'sábado',
    'domingo',
  ];

  /// "P 12,5 g · C 30 g · G 4 g".
  static String macros(double protein, double carbs, double fat) =>
      'P ${Formatters.grams(protein)} · C ${Formatters.grams(carbs)} · '
      'G ${Formatters.grams(fat)}';

  /// "Total: 350 kcal".
  static String total(double kcal) => 'Total: ${Formatters.kcal(kcal)}';

  /// "Arroz branco, Feijão carioca".
  static String itemNames(List<MealItem> items) =>
      items.map((i) => i.name).join(', ');
}
