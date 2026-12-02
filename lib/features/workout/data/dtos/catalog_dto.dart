import 'package:json_annotation/json_annotation.dart';

import '../../domain/catalog.dart';

part 'catalog_dto.g.dart';

/// `assets/catalog/catalog.json` (spec §10.3, decisões P11/P12).
@JsonSerializable(createToJson: false)
class CatalogDto {
  const CatalogDto({
    required this.versao,
    required this.grupos,
    required this.exercicios,
    required this.cardio,
  });

  factory CatalogDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogDtoFromJson(json);

  final int versao;
  final List<MuscleGroupDto> grupos;
  final List<ExerciseDto> exercicios;
  final List<CardioModalityDto> cardio;

  Catalog toEntity() => Catalog(
    groups: [for (final g in grupos) g.toEntity()],
    exercises: [for (final e in exercicios) e.toEntity()],
    cardio: [for (final c in cardio) c.toEntity()],
  );
}

@JsonSerializable(createToJson: false)
class MuscleGroupDto {
  const MuscleGroupDto({
    required this.id,
    required this.nome,
    this.icone,
    required this.ordem,
  });

  factory MuscleGroupDto.fromJson(Map<String, dynamic> json) =>
      _$MuscleGroupDtoFromJson(json);

  final String id;
  final String nome;
  final String? icone;
  final int ordem;

  MuscleGroup toEntity() =>
      MuscleGroup(id: id, name: nome, iconAsset: icone, order: ordem);
}

@JsonSerializable(createToJson: false)
class ExerciseDto {
  const ExerciseDto({
    required this.id,
    required this.nome,
    required this.grupoId,
    required this.musculos,
    required this.series,
    this.reps,
    required this.ateFalha,
    required this.instrucoes,
    this.imagem,
  });

  factory ExerciseDto.fromJson(Map<String, dynamic> json) =>
      _$ExerciseDtoFromJson(json);

  final String id;
  final String nome;
  final String grupoId;
  final List<String> musculos;
  final int series;
  final int? reps;
  final bool ateFalha;
  final List<String> instrucoes;
  final String? imagem;

  Exercise toEntity() => Exercise(
    id: id,
    name: nome,
    groupId: grupoId,
    muscles: musculos,
    sets: series,
    reps: ateFalha ? null : reps,
    toFailure: ateFalha,
    instructions: instrucoes,
    image: imagem,
  );
}

@JsonSerializable(createToJson: false)
class CardioModalityDto {
  const CardioModalityDto({
    required this.id,
    required this.nome,
    required this.met,
  });

  factory CardioModalityDto.fromJson(Map<String, dynamic> json) =>
      _$CardioModalityDtoFromJson(json);

  final String id;
  final String nome;
  final double met;

  CardioModality toEntity() => CardioModality(id: id, name: nome, met: met);
}
