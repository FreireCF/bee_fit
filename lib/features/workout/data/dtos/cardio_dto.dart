import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/timestamp_converter.dart';
import '../../domain/cardio_entry.dart';

part 'cardio_dto.g.dart';

/// Documento `users/{uid}/cardio/{id}` (spec §10.1).
@JsonSerializable(includeIfNull: false)
class CardioDto {
  const CardioDto({
    required this.modalidade,
    required this.dataHora,
    required this.duracaoMin,
    this.distanciaKm,
    required this.kcalEstimadas,
  });

  factory CardioDto.fromJson(Map<String, dynamic> json) =>
      _$CardioDtoFromJson(json);

  factory CardioDto.fromEntity(CardioEntry e) => CardioDto(
    modalidade: e.modalityId,
    dataHora: e.dateTime,
    duracaoMin: e.durationMin,
    distanciaKm: e.distanceKm,
    kcalEstimadas: e.estimatedKcal,
  );

  final String modalidade;
  @TimestampConverter()
  final DateTime dataHora;
  final int duracaoMin;
  final double? distanciaKm;
  final int kcalEstimadas;

  Map<String, dynamic> toJson() => _$CardioDtoToJson(this);

  CardioEntry toEntity(String id) => CardioEntry(
    id: id,
    modalityId: modalidade,
    dateTime: dataHora,
    durationMin: duracaoMin,
    distanceKm: distanciaKm,
    estimatedKcal: kcalEstimadas,
  );
}
