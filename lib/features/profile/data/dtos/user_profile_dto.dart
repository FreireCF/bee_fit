import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/timestamp_converter.dart';
import '../../domain/profile_enums.dart';
import '../../domain/user_profile.dart';

part 'user_profile_dto.g.dart';

/// Documento `users/{uid}` do Firestore (spec §10.1).
@JsonSerializable()
class UserProfileDto {
  const UserProfileDto({
    required this.nome,
    required this.email,
    required this.sexo,
    required this.idade,
    required this.pesoKg,
    required this.alturaCm,
    required this.nivelAtividade,
    required this.objetivo,
    required this.metaKcalCalculada,
    this.metaKcalManual,
    this.lembreteAtivo = false,
    this.lembreteHorario = UserProfile.defaultReminderTime,
    required this.criadoEm,
    required this.atualizadoEm,
  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDtoFromJson(json);

  factory UserProfileDto.fromEntity(UserProfile p) => UserProfileDto(
    nome: p.name,
    email: p.email,
    sexo: _sexToValue[p.sex]!,
    idade: p.age,
    pesoKg: p.weightKg,
    alturaCm: p.heightCm,
    nivelAtividade: _activityToValue[p.activityLevel]!,
    objetivo: _goalToValue[p.goal]!,
    metaKcalCalculada: p.calculatedCalorieGoal,
    metaKcalManual: p.manualCalorieGoal,
    lembreteAtivo: p.reminderEnabled,
    lembreteHorario: p.reminderTime,
    criadoEm: p.createdAt,
    atualizadoEm: p.updatedAt,
  );

  final String nome;
  final String email;
  final String sexo;
  final int idade;
  final double pesoKg;
  final int alturaCm;
  final String nivelAtividade;
  final String objetivo;
  final int metaKcalCalculada;
  final int? metaKcalManual;
  @JsonKey(defaultValue: false)
  final bool lembreteAtivo;
  @JsonKey(defaultValue: UserProfile.defaultReminderTime)
  final String lembreteHorario;
  @TimestampConverter()
  final DateTime criadoEm;
  @TimestampConverter()
  final DateTime atualizadoEm;

  Map<String, dynamic> toJson() => _$UserProfileDtoToJson(this);

  /// Lança [FormatException] se algum valor de enum for desconhecido.
  UserProfile toEntity() => UserProfile(
    name: nome,
    email: email,
    sex: _decode(_sexToValue, sexo, 'sexo'),
    age: idade,
    weightKg: pesoKg,
    heightCm: alturaCm,
    activityLevel: _decode(_activityToValue, nivelAtividade, 'nivelAtividade'),
    goal: _decode(_goalToValue, objetivo, 'objetivo'),
    calculatedCalorieGoal: metaKcalCalculada,
    manualCalorieGoal: metaKcalManual,
    reminderEnabled: lembreteAtivo,
    reminderTime: lembreteHorario,
    createdAt: criadoEm,
    updatedAt: atualizadoEm,
  );

  static const Map<Sex, String> _sexToValue = {
    Sex.female: 'feminino',
    Sex.male: 'masculino',
  };

  static const Map<ActivityLevel, String> _activityToValue = {
    ActivityLevel.sedentary: 'sedentario',
    ActivityLevel.light: 'leve',
    ActivityLevel.moderate: 'moderado',
    ActivityLevel.high: 'alto',
    ActivityLevel.veryHigh: 'muitoAlto',
  };

  static const Map<Goal, String> _goalToValue = {
    Goal.loseWeight: 'emagrecer',
    Goal.maintain: 'manter',
    Goal.gainMass: 'ganharMassa',
  };

  static T _decode<T>(Map<T, String> values, String raw, String field) {
    for (final entry in values.entries) {
      if (entry.value == raw) return entry.key;
    }
    throw FormatException('Valor inválido em $field: $raw');
  }
}
