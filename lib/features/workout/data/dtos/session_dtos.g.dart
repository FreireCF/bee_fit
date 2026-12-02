// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetEntryDto _$SetEntryDtoFromJson(Map<String, dynamic> json) => SetEntryDto(
  reps: (json['reps'] as num).toInt(),
  cargaKg: (json['cargaKg'] as num).toDouble(),
);

Map<String, dynamic> _$SetEntryDtoToJson(SetEntryDto instance) =>
    <String, dynamic>{'reps': instance.reps, 'cargaKg': instance.cargaKg};

SessionExerciseDto _$SessionExerciseDtoFromJson(Map<String, dynamic> json) =>
    SessionExerciseDto(
      exercicioId: json['exercicioId'] as String,
      series: (json['series'] as List<dynamic>)
          .map((e) => SetEntryDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SessionExerciseDtoToJson(SessionExerciseDto instance) =>
    <String, dynamic>{
      'exercicioId': instance.exercicioId,
      'series': instance.series.map((e) => e.toJson()).toList(),
    };

WorkoutSessionDto _$WorkoutSessionDtoFromJson(Map<String, dynamic> json) =>
    WorkoutSessionDto(
      inicio: const TimestampConverter().fromJson(json['inicio'] as Timestamp),
      fim: const TimestampConverter().fromJson(json['fim'] as Timestamp),
      grupos: (json['grupos'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      exercicios: (json['exercicios'] as List<dynamic>)
          .map((e) => SessionExerciseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      volumeTotal: (json['volumeTotal'] as num).toDouble(),
      recordes: (json['recordes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      exercicioIds: (json['exercicioIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$WorkoutSessionDtoToJson(WorkoutSessionDto instance) =>
    <String, dynamic>{
      'inicio': const TimestampConverter().toJson(instance.inicio),
      'fim': const TimestampConverter().toJson(instance.fim),
      'grupos': instance.grupos,
      'exercicios': instance.exercicios.map((e) => e.toJson()).toList(),
      'volumeTotal': instance.volumeTotal,
      'recordes': instance.recordes,
      'exercicioIds': instance.exercicioIds,
    };

ActiveSetDto _$ActiveSetDtoFromJson(Map<String, dynamic> json) => ActiveSetDto(
  reps: (json['reps'] as num?)?.toInt(),
  cargaKg: (json['cargaKg'] as num?)?.toDouble(),
  feita: json['feita'] as bool,
);

Map<String, dynamic> _$ActiveSetDtoToJson(ActiveSetDto instance) =>
    <String, dynamic>{
      'reps': instance.reps,
      'cargaKg': instance.cargaKg,
      'feita': instance.feita,
    };

ActiveExerciseDto _$ActiveExerciseDtoFromJson(Map<String, dynamic> json) =>
    ActiveExerciseDto(
      exercicioId: json['exercicioId'] as String,
      series: (json['series'] as List<dynamic>)
          .map((e) => ActiveSetDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActiveExerciseDtoToJson(ActiveExerciseDto instance) =>
    <String, dynamic>{
      'exercicioId': instance.exercicioId,
      'series': instance.series.map((e) => e.toJson()).toList(),
    };

ActiveSessionDto _$ActiveSessionDtoFromJson(Map<String, dynamic> json) =>
    ActiveSessionDto(
      inicio: const TimestampConverter().fromJson(json['inicio'] as Timestamp),
      grupos: (json['grupos'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      exercicios: (json['exercicios'] as List<dynamic>)
          .map((e) => ActiveExerciseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      ultimaSerieEm: const NullableTimestampConverter().fromJson(
        json['ultimaSerieEm'] as Timestamp?,
      ),
    );

Map<String, dynamic> _$ActiveSessionDtoToJson(ActiveSessionDto instance) =>
    <String, dynamic>{
      'inicio': const TimestampConverter().toJson(instance.inicio),
      'grupos': instance.grupos,
      'exercicios': instance.exercicios.map((e) => e.toJson()).toList(),
      'ultimaSerieEm': const NullableTimestampConverter().toJson(
        instance.ultimaSerieEm,
      ),
    };
