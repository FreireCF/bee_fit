import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/timestamp_converter.dart';
import '../../domain/active_session.dart';
import '../../domain/workout_session.dart';

part 'session_dtos.g.dart';

/// Série feita de `sessoes/{id}.exercicios[].series[]`.
@JsonSerializable()
class SetEntryDto {
  const SetEntryDto({required this.reps, required this.cargaKg});

  factory SetEntryDto.fromJson(Map<String, dynamic> json) =>
      _$SetEntryDtoFromJson(json);

  factory SetEntryDto.fromEntity(SetEntry s) =>
      SetEntryDto(reps: s.reps, cargaKg: s.weightKg);

  final int reps;
  final double cargaKg;

  Map<String, dynamic> toJson() => _$SetEntryDtoToJson(this);

  SetEntry toEntity() => SetEntry(reps: reps, weightKg: cargaKg);
}

@JsonSerializable(explicitToJson: true)
class SessionExerciseDto {
  const SessionExerciseDto({required this.exercicioId, required this.series});

  factory SessionExerciseDto.fromJson(Map<String, dynamic> json) =>
      _$SessionExerciseDtoFromJson(json);

  factory SessionExerciseDto.fromEntity(SessionExercise e) =>
      SessionExerciseDto(
        exercicioId: e.exerciseId,
        series: [for (final s in e.sets) SetEntryDto.fromEntity(s)],
      );

  final String exercicioId;
  final List<SetEntryDto> series;

  Map<String, dynamic> toJson() => _$SessionExerciseDtoToJson(this);

  SessionExercise toEntity() => SessionExercise(
    exerciseId: exercicioId,
    sets: [for (final s in series) s.toEntity()],
  );
}

/// Documento `users/{uid}/sessoes/{id}` (spec §10.1).
@JsonSerializable(explicitToJson: true)
class WorkoutSessionDto {
  const WorkoutSessionDto({
    required this.inicio,
    required this.fim,
    required this.grupos,
    required this.exercicios,
    required this.volumeTotal,
    required this.recordes,
    required this.exercicioIds,
  });

  factory WorkoutSessionDto.fromJson(Map<String, dynamic> json) =>
      _$WorkoutSessionDtoFromJson(json);

  factory WorkoutSessionDto.fromEntity(WorkoutSession s) => WorkoutSessionDto(
    inicio: s.startedAt,
    fim: s.endedAt,
    grupos: s.groupIds,
    exercicios: [for (final e in s.exercises) SessionExerciseDto.fromEntity(e)],
    volumeTotal: s.totalVolume,
    recordes: s.records,
    exercicioIds: s.exerciseIds,
  );

  @TimestampConverter()
  final DateTime inicio;
  @TimestampConverter()
  final DateTime fim;
  final List<String> grupos;
  final List<SessionExerciseDto> exercicios;
  final double volumeTotal;
  final List<String> recordes;

  /// Redundante, para `array-contains` no Progresso.
  final List<String> exercicioIds;

  Map<String, dynamic> toJson() => _$WorkoutSessionDtoToJson(this);

  WorkoutSession toEntity(String id) => WorkoutSession(
    id: id,
    startedAt: inicio,
    endedAt: fim,
    groupIds: grupos,
    exercises: [for (final e in exercicios) e.toEntity()],
    totalVolume: volumeTotal,
    records: recordes,
  );
}

/// Série de `estado/sessaoAtiva.exercicios[].series[]`, feita ou não.
@JsonSerializable()
class ActiveSetDto {
  const ActiveSetDto({this.reps, this.cargaKg, required this.feita});

  factory ActiveSetDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveSetDtoFromJson(json);

  factory ActiveSetDto.fromEntity(ActiveSet s) =>
      ActiveSetDto(reps: s.reps, cargaKg: s.weightKg, feita: s.done);

  final int? reps;
  final double? cargaKg;
  final bool feita;

  Map<String, dynamic> toJson() => _$ActiveSetDtoToJson(this);

  ActiveSet toEntity() => ActiveSet(reps: reps, weightKg: cargaKg, done: feita);
}

@JsonSerializable(explicitToJson: true)
class ActiveExerciseDto {
  const ActiveExerciseDto({required this.exercicioId, required this.series});

  factory ActiveExerciseDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveExerciseDtoFromJson(json);

  factory ActiveExerciseDto.fromEntity(ActiveExercise e) => ActiveExerciseDto(
    exercicioId: e.exerciseId,
    series: [for (final s in e.sets) ActiveSetDto.fromEntity(s)],
  );

  final String exercicioId;
  final List<ActiveSetDto> series;

  Map<String, dynamic> toJson() => _$ActiveExerciseDtoToJson(this);

  ActiveExercise toEntity() => ActiveExercise(
    exerciseId: exercicioId,
    sets: [for (final s in series) s.toEntity()],
  );
}

/// Documento `users/{uid}/estado/sessaoAtiva` (spec §10.1).
@JsonSerializable(explicitToJson: true)
class ActiveSessionDto {
  const ActiveSessionDto({
    required this.inicio,
    required this.grupos,
    required this.exercicios,
    this.ultimaSerieEm,
  });

  factory ActiveSessionDto.fromJson(Map<String, dynamic> json) =>
      _$ActiveSessionDtoFromJson(json);

  factory ActiveSessionDto.fromEntity(ActiveSession s) => ActiveSessionDto(
    inicio: s.startedAt,
    grupos: s.groupIds,
    exercicios: [for (final e in s.exercises) ActiveExerciseDto.fromEntity(e)],
    ultimaSerieEm: s.lastSetAt,
  );

  @TimestampConverter()
  final DateTime inicio;
  final List<String> grupos;
  final List<ActiveExerciseDto> exercicios;
  @NullableTimestampConverter()
  final DateTime? ultimaSerieEm;

  Map<String, dynamic> toJson() => _$ActiveSessionDtoToJson(this);

  ActiveSession toEntity() => ActiveSession(
    startedAt: inicio,
    groupIds: grupos,
    exercises: [for (final e in exercicios) e.toEntity()],
    lastSetAt: ultimaSerieEm,
  );
}
