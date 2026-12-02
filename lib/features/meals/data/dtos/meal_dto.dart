import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/timestamp_converter.dart';
import '../../domain/meal.dart';
import '../../domain/meal_item.dart';
import '../../domain/meal_type.dart';

part 'meal_dto.g.dart';

/// Item de `refeicoes/{id}.itens[]` (spec §10.1).
@JsonSerializable()
class MealItemDto {
  const MealItemDto({
    required this.nome,
    required this.gramas,
    required this.kcal,
    required this.proteina,
    required this.carbo,
    required this.gordura,
    required this.origem,
  });

  factory MealItemDto.fromJson(Map<String, dynamic> json) =>
      _$MealItemDtoFromJson(json);

  factory MealItemDto.fromEntity(MealItem i) => MealItemDto(
    nome: i.name,
    gramas: i.grams,
    kcal: i.kcal,
    proteina: i.protein,
    carbo: i.carbs,
    gordura: i.fat,
    origem: i.source == MealItemSource.ai ? 'ia' : 'manual',
  );

  final String nome;
  final double gramas;
  final double kcal;
  final double proteina;
  final double carbo;
  final double gordura;

  /// `ia` | `manual`.
  final String origem;

  Map<String, dynamic> toJson() => _$MealItemDtoToJson(this);

  MealItem toEntity() => MealItem(
    name: nome,
    grams: gramas,
    kcal: kcal,
    protein: proteina,
    carbs: carbo,
    fat: gordura,
    source: origem == 'ia' ? MealItemSource.ai : MealItemSource.manual,
  );
}

/// `refeicoes/{id}.totais`.
@JsonSerializable()
class NutritionTotalsDto {
  const NutritionTotalsDto({
    required this.kcal,
    required this.proteina,
    required this.carbo,
    required this.gordura,
  });

  factory NutritionTotalsDto.fromJson(Map<String, dynamic> json) =>
      _$NutritionTotalsDtoFromJson(json);

  factory NutritionTotalsDto.fromEntity(NutritionTotals t) =>
      NutritionTotalsDto(
        kcal: t.kcal,
        proteina: t.protein,
        carbo: t.carbs,
        gordura: t.fat,
      );

  final double kcal;
  final double proteina;
  final double carbo;
  final double gordura;

  Map<String, dynamic> toJson() => _$NutritionTotalsDtoToJson(this);
}

/// Documento `users/{uid}/refeicoes/{id}` (spec §10.1).
@JsonSerializable(explicitToJson: true)
class MealDto {
  const MealDto({
    required this.tipo,
    required this.dataHora,
    required this.itens,
    required this.totais,
    required this.origem,
    required this.criadoEm,
    required this.atualizadoEm,
  });

  factory MealDto.fromJson(Map<String, dynamic> json) =>
      _$MealDtoFromJson(json);

  /// Os totais são sempre recalculados a partir dos itens.
  factory MealDto.fromEntity(Meal m) => MealDto(
    tipo: typeIds[m.type]!,
    dataHora: m.dateTime,
    itens: [for (final i in m.items) MealItemDto.fromEntity(i)],
    totais: NutritionTotalsDto.fromEntity(m.totals),
    origem: sourceIds[m.source]!,
    criadoEm: m.createdAt,
    atualizadoEm: m.updatedAt,
  );

  static const Map<MealType, String> typeIds = {
    MealType.breakfast: 'cafe',
    MealType.lunch: 'almoco',
    MealType.snack: 'lanche',
    MealType.dinner: 'jantar',
    MealType.other: 'outros',
  };

  static const Map<MealSource, String> sourceIds = {
    MealSource.text: 'texto',
    MealSource.photo: 'foto',
    MealSource.manual: 'manual',
  };

  /// `cafe` → [MealType.breakfast]; desconhecido → `null`.
  static MealType? typeFromId(String? id) {
    for (final e in typeIds.entries) {
      if (e.value == id) return e.key;
    }
    return null;
  }

  final String tipo;
  @TimestampConverter()
  final DateTime dataHora;
  final List<MealItemDto> itens;
  final NutritionTotalsDto totais;
  final String origem;
  @TimestampConverter()
  final DateTime criadoEm;
  @TimestampConverter()
  final DateTime atualizadoEm;

  Map<String, dynamic> toJson() => _$MealDtoToJson(this);

  Meal toEntity(String id) => Meal(
    id: id,
    type: typeFromId(tipo) ?? MealType.other,
    dateTime: dataHora,
    items: [for (final i in itens) i.toEntity()],
    source: sourceIds.entries
        .firstWhere(
          (e) => e.value == origem,
          orElse: () => const MapEntry(MealSource.manual, 'manual'),
        )
        .key,
    createdAt: criadoEm,
    updatedAt: atualizadoEm,
  );
}
