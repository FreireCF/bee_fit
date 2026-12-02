import 'package:bee_fit/features/meals/domain/meal.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:bee_fit/features/meals/domain/meal_item_scaler.dart';
import 'package:bee_fit/features/meals/domain/meal_source_resolver.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';
import 'package:bee_fit/features/meals/domain/meal_type_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_meal_repositories.dart';

void main() {
  group('MealTypeResolver (limites da spec §4.2)', () {
    const resolver = MealTypeResolver();
    MealType at(int h, int m) => resolver.resolve(DateTime(2026, 9, 28, h, m));

    test('café até 09:59, almoço 10:00–14:59', () {
      expect(at(0, 0), MealType.breakfast);
      expect(at(9, 59), MealType.breakfast);
      expect(at(10, 0), MealType.lunch);
      expect(at(14, 59), MealType.lunch);
    });

    test('lanche 15:00–17:59, jantar 18:00–23:59; nunca Outros', () {
      expect(at(15, 0), MealType.snack);
      expect(at(17, 59), MealType.snack);
      expect(at(18, 0), MealType.dinner);
      expect(at(23, 59), MealType.dinner);
      for (var h = 0; h < 24; h++) {
        expect(at(h, 30), isNot(MealType.other));
      }
    });
  });

  group('MealItemScaler', () {
    const scaler = MealItemScaler();
    final rice = sampleItem(
      'Arroz',
      grams: 100,
      kcal: 130,
      protein: 2.5,
      carbs: 28,
      fat: 0.3,
    );

    test('recalcula proporcionalmente às gramas originais', () {
      final scaled = scaler.scale(rice, 150);
      expect(scaled.grams, 150);
      expect(scaled.kcal, 195);
      expect(scaled.protein, 3.8); // 3,75 → 1 casa
      expect(scaled.carbs, 42);
      expect(scaled.fat, 0.5); // 0,45 → 0,5
      expect(scaled.name, 'Arroz');
      expect(scaled.source, MealItemSource.ai);
    });

    test('parte sempre do original (sem acumular arredondamento)', () {
      final once = scaler.scale(rice, 33);
      final back = scaler.scale(rice, 100);
      expect(once.kcal, 42.9);
      expect(back, rice);
    });

    test('gramas originais 0: só as gramas mudam', () {
      final zero = rice.copyWith(grams: 0, kcal: 10);
      expect(scaler.scale(zero, 50), zero.copyWith(grams: 50));
    });
  });

  test('totais = soma dos itens', () {
    final totals = NutritionTotals.of([
      sampleItem('A', kcal: 100, protein: 10, carbs: 5, fat: 2),
      sampleItem('B', kcal: 50.5, protein: 1, carbs: 10, fat: 0.5),
    ]);
    expect(
      totals,
      const NutritionTotals(kcal: 150.5, protein: 11, carbs: 15, fat: 2.5),
    );
    expect(NutritionTotals.of(const []), const NutritionTotals());
    expect(sampleMeal('m', DateTime(2026, 9, 28)).totals.kcal, 130 + 76);
  });

  group('MealSourceResolver', () {
    const resolver = MealSourceResolver();
    final ai = sampleItem('IA');
    final manual = sampleItem('Manual', source: MealItemSource.manual);

    test('todos manuais → manual, mesmo depois de uma análise', () {
      expect(
        resolver.resolve([manual], lastAnalysis: MealSource.photo),
        MealSource.manual,
      );
    });

    test('com item da IA: a última análise decide', () {
      expect(
        resolver.resolve([ai, manual], lastAnalysis: MealSource.photo),
        MealSource.photo,
      );
      expect(
        resolver.resolve([ai], lastAnalysis: MealSource.text),
        MealSource.text,
      );
    });

    test('edição sem análise nova mantém a origem gravada', () {
      expect(
        resolver.resolve([ai], previous: MealSource.photo),
        MealSource.photo,
      );
      expect(
        resolver.resolve([ai, manual], previous: MealSource.manual),
        MealSource.text,
      );
    });
  });
}
