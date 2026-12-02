import 'package:freezed_annotation/freezed_annotation.dart';

part 'cardio_entry.freezed.dart';

/// Registro de cardio (`users/{uid}/cardio/{id}`, spec §4.4, §10.1).
@freezed
abstract class CardioEntry with _$CardioEntry {
  const factory CardioEntry({
    /// Vazio antes de gravar; o repositório gera o id.
    @Default('') String id,
    required String modalityId,
    required DateTime dateTime,
    required int durationMin,
    double? distanceKm,
    required int estimatedKcal,
  }) = _CardioEntry;
}
