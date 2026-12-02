// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MealItemDto _$MealItemDtoFromJson(Map<String, dynamic> json) => MealItemDto(
  nome: json['nome'] as String,
  gramas: (json['gramas'] as num).toDouble(),
  kcal: (json['kcal'] as num).toDouble(),
  proteina: (json['proteina'] as num).toDouble(),
  carbo: (json['carbo'] as num).toDouble(),
  gordura: (json['gordura'] as num).toDouble(),
  origem: json['origem'] as String,
);

Map<String, dynamic> _$MealItemDtoToJson(MealItemDto instance) =>
    <String, dynamic>{
      'nome': instance.nome,
      'gramas': instance.gramas,
      'kcal': instance.kcal,
      'proteina': instance.proteina,
      'carbo': instance.carbo,
      'gordura': instance.gordura,
      'origem': instance.origem,
    };

NutritionTotalsDto _$NutritionTotalsDtoFromJson(Map<String, dynamic> json) =>
    NutritionTotalsDto(
      kcal: (json['kcal'] as num).toDouble(),
      proteina: (json['proteina'] as num).toDouble(),
      carbo: (json['carbo'] as num).toDouble(),
      gordura: (json['gordura'] as num).toDouble(),
    );

Map<String, dynamic> _$NutritionTotalsDtoToJson(NutritionTotalsDto instance) =>
    <String, dynamic>{
      'kcal': instance.kcal,
      'proteina': instance.proteina,
      'carbo': instance.carbo,
      'gordura': instance.gordura,
    };

MealDto _$MealDtoFromJson(Map<String, dynamic> json) => MealDto(
  tipo: json['tipo'] as String,
  dataHora: const TimestampConverter().fromJson(json['dataHora'] as Timestamp),
  itens: (json['itens'] as List<dynamic>)
      .map((e) => MealItemDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  totais: NutritionTotalsDto.fromJson(json['totais'] as Map<String, dynamic>),
  origem: json['origem'] as String,
  criadoEm: const TimestampConverter().fromJson(json['criadoEm'] as Timestamp),
  atualizadoEm: const TimestampConverter().fromJson(
    json['atualizadoEm'] as Timestamp,
  ),
);

Map<String, dynamic> _$MealDtoToJson(MealDto instance) => <String, dynamic>{
  'tipo': instance.tipo,
  'dataHora': const TimestampConverter().toJson(instance.dataHora),
  'itens': instance.itens.map((e) => e.toJson()).toList(),
  'totais': instance.totais.toJson(),
  'origem': instance.origem,
  'criadoEm': const TimestampConverter().toJson(instance.criadoEm),
  'atualizadoEm': const TimestampConverter().toJson(instance.atualizadoEm),
};
