// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cardio_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardioDto _$CardioDtoFromJson(Map<String, dynamic> json) => CardioDto(
  modalidade: json['modalidade'] as String,
  dataHora: const TimestampConverter().fromJson(json['dataHora'] as Timestamp),
  duracaoMin: (json['duracaoMin'] as num).toInt(),
  distanciaKm: (json['distanciaKm'] as num?)?.toDouble(),
  kcalEstimadas: (json['kcalEstimadas'] as num).toInt(),
);

Map<String, dynamic> _$CardioDtoToJson(CardioDto instance) => <String, dynamic>{
  'modalidade': instance.modalidade,
  'dataHora': const TimestampConverter().toJson(instance.dataHora),
  'duracaoMin': instance.duracaoMin,
  'distanciaKm': ?instance.distanciaKm,
  'kcalEstimadas': instance.kcalEstimadas,
};
