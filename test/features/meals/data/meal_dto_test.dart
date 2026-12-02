import 'package:bee_fit/features/meals/data/dtos/meal_dto.dart';
import 'package:bee_fit/features/meals/domain/meal.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_meal_repositories.dart';

void main() {
  final at = DateTime(2026, 9, 28, 12, 30);

  test('entidade → campos da spec §10.1, com totais recalculados', () {
    final json = MealDto.fromEntity(
      sampleMeal(
        'm1',
        at,
        type: MealType.breakfast,
        source: MealSource.photo,
        items: [
          sampleItem(
            'Ovo',
            grams: 50,
            kcal: 70,
            protein: 6,
            carbs: 0.5,
            fat: 5,
          ),
          sampleItem(
            'Café',
            grams: 100,
            kcal: 2,
            protein: 0,
            carbs: 0,
            fat: 0,
            source: MealItemSource.manual,
          ),
        ],
      ),
    ).toJson();

    expect(json['tipo'], 'cafe');
    expect(json['dataHora'], Timestamp.fromDate(at));
    expect(json['origem'], 'foto');
    expect(json['criadoEm'], Timestamp.fromDate(at));
    expect(json['atualizadoEm'], Timestamp.fromDate(at));
    expect(json['totais'], {
      'kcal': 72.0,
      'proteina': 6.0,
      'carbo': 0.5,
      'gordura': 5.0,
    });
    expect((json['itens'] as List).first, {
      'nome': 'Ovo',
      'gramas': 50.0,
      'kcal': 70.0,
      'proteina': 6.0,
      'carbo': 0.5,
      'gordura': 5.0,
      'origem': 'ia',
    });
    expect(((json['itens'] as List).last as Map)['origem'], 'manual');
  });

  test('todos os tipos e origens têm id do Firestore', () {
    expect(MealDto.typeIds.keys, MealType.values);
    expect(MealDto.sourceIds.keys, MealSource.values);
    expect(MealDto.typeIds.values, [
      'cafe',
      'almoco',
      'lanche',
      'jantar',
      'outros',
    ]);
    expect(MealDto.typeFromId('jantar'), MealType.dinner);
    expect(MealDto.typeFromId('x'), isNull);
    expect(MealDto.typeFromId(null), isNull);
  });

  test(
    'documento → entidade (inteiros viram double; tipo desconhecido → Outros)',
    () {
      final meal = MealDto.fromJson({
        'tipo': 'ceia',
        'dataHora': Timestamp.fromDate(at),
        'itens': [
          {
            'nome': 'Iogurte',
            'gramas': 170,
            'kcal': 100,
            'proteina': 6,
            'carbo': 12,
            'gordura': 3,
            'origem': 'manual',
          },
        ],
        'totais': {'kcal': 100, 'proteina': 6, 'carbo': 12, 'gordura': 3},
        'origem': 'manual',
        'criadoEm': Timestamp.fromDate(at),
        'atualizadoEm': Timestamp.fromDate(at),
      }).toEntity('abc');

      expect(meal.id, 'abc');
      expect(meal.type, MealType.other);
      expect(meal.source, MealSource.manual);
      expect(meal.items.single.grams, 170.0);
      expect(meal.items.single.source, MealItemSource.manual);
      expect(meal.totals.kcal, 100);
    },
  );
}
