// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CatalogDto _$CatalogDtoFromJson(Map<String, dynamic> json) => CatalogDto(
  versao: (json['versao'] as num).toInt(),
  grupos: (json['grupos'] as List<dynamic>)
      .map((e) => MuscleGroupDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  exercicios: (json['exercicios'] as List<dynamic>)
      .map((e) => ExerciseDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  cardio: (json['cardio'] as List<dynamic>)
      .map((e) => CardioModalityDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

MuscleGroupDto _$MuscleGroupDtoFromJson(Map<String, dynamic> json) =>
    MuscleGroupDto(
      id: json['id'] as String,
      nome: json['nome'] as String,
      icone: json['icone'] as String?,
      ordem: (json['ordem'] as num).toInt(),
    );

ExerciseDto _$ExerciseDtoFromJson(Map<String, dynamic> json) => ExerciseDto(
  id: json['id'] as String,
  nome: json['nome'] as String,
  grupoId: json['grupoId'] as String,
  musculos: (json['musculos'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  series: (json['series'] as num).toInt(),
  reps: (json['reps'] as num?)?.toInt(),
  ateFalha: json['ateFalha'] as bool,
  instrucoes: (json['instrucoes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  imagem: json['imagem'] as String?,
);

CardioModalityDto _$CardioModalityDtoFromJson(Map<String, dynamic> json) =>
    CardioModalityDto(
      id: json['id'] as String,
      nome: json['nome'] as String,
      met: (json['met'] as num).toDouble(),
    );
