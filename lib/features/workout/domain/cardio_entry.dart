import 'package:freezed_annotation/freezed_annotation.dart';

part 'cardio_entry.freezed.dart';

@freezed
abstract class CardioEntry with _$CardioEntry {
  const factory CardioEntry({
    @Default('') String id,
    required String modalityId,
    required DateTime dateTime,
    required int durationMin,
    double? distanceKm,
    required int estimatedKcal,
  }) = _CardioEntry;
}
