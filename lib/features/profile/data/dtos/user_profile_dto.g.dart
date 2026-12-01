// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileDto _$UserProfileDtoFromJson(Map<String, dynamic> json) =>
    UserProfileDto(
      nome: json['nome'] as String,
      email: json['email'] as String,
      sexo: json['sexo'] as String,
      idade: (json['idade'] as num).toInt(),
      pesoKg: (json['pesoKg'] as num).toDouble(),
      alturaCm: (json['alturaCm'] as num).toInt(),
      nivelAtividade: json['nivelAtividade'] as String,
      objetivo: json['objetivo'] as String,
      metaKcalCalculada: (json['metaKcalCalculada'] as num).toInt(),
      metaKcalManual: (json['metaKcalManual'] as num?)?.toInt(),
      lembreteAtivo: json['lembreteAtivo'] as bool? ?? false,
      lembreteHorario: json['lembreteHorario'] as String? ?? '18:00',
      criadoEm: const TimestampConverter().fromJson(
        json['criadoEm'] as Timestamp,
      ),
      atualizadoEm: const TimestampConverter().fromJson(
        json['atualizadoEm'] as Timestamp,
      ),
    );

Map<String, dynamic> _$UserProfileDtoToJson(UserProfileDto instance) =>
    <String, dynamic>{
      'nome': instance.nome,
      'email': instance.email,
      'sexo': instance.sexo,
      'idade': instance.idade,
      'pesoKg': instance.pesoKg,
      'alturaCm': instance.alturaCm,
      'nivelAtividade': instance.nivelAtividade,
      'objetivo': instance.objetivo,
      'metaKcalCalculada': instance.metaKcalCalculada,
      'metaKcalManual': instance.metaKcalManual,
      'lembreteAtivo': instance.lembreteAtivo,
      'lembreteHorario': instance.lembreteHorario,
      'criadoEm': const TimestampConverter().toJson(instance.criadoEm),
      'atualizadoEm': const TimestampConverter().toJson(instance.atualizadoEm),
    };
