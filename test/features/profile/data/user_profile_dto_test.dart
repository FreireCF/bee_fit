import 'package:bee_fit/features/profile/data/dtos/user_profile_dto.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_profile_repository.dart';

Map<String, dynamic> _json({
  String sexo = 'masculino',
  String nivelAtividade = 'moderado',
  String objetivo = 'emagrecer',
}) => {
  'nome': 'Luis Fernando',
  'email': 'luis@email.com',
  'sexo': sexo,
  'idade': 28,
  'pesoKg': 69,
  'alturaCm': 174,
  'nivelAtividade': nivelAtividade,
  'objetivo': objetivo,
  'metaKcalCalculada': 1850,
  'metaKcalManual': null,
  'lembreteAtivo': false,
  'lembreteHorario': '18:00',
  'criadoEm': Timestamp.fromDate(DateTime(2026, 3, 2)),
  'atualizadoEm': Timestamp.fromDate(DateTime(2026, 3, 2)),
};

void main() {
  test('documento do Firestore → entidade', () {
    final profile = UserProfileDto.fromJson(_json()).toEntity();
    expect(profile, sampleProfile());
  });

  test('entidade → documento usa os campos e valores da spec §10.1', () {
    final json = UserProfileDto.fromEntity(
      sampleProfile(manualCalorieGoal: 2000),
    ).toJson();

    expect(json['sexo'], 'masculino');
    expect(json['nivelAtividade'], 'moderado');
    expect(json['objetivo'], 'emagrecer');
    expect(json['pesoKg'], 69.0);
    expect(json['metaKcalManual'], 2000);
    expect(json['criadoEm'], Timestamp.fromDate(DateTime(2026, 3, 2)));
  });

  test('ida e volta preserva todos os valores de enum', () {
    for (final sex in Sex.values) {
      for (final level in ActivityLevel.values) {
        for (final goal in Goal.values) {
          final profile = sampleProfile().copyWith(
            sex: sex,
            activityLevel: level,
            goal: goal,
          );
          final json = UserProfileDto.fromEntity(profile).toJson();
          expect(UserProfileDto.fromJson(json).toEntity(), profile);
        }
      }
    }
  });

  test('strings de enum do Firestore', () {
    const values = {
      'sedentario': ActivityLevel.sedentary,
      'leve': ActivityLevel.light,
      'moderado': ActivityLevel.moderate,
      'alto': ActivityLevel.high,
      'muitoAlto': ActivityLevel.veryHigh,
    };
    values.forEach((raw, level) {
      expect(
        UserProfileDto.fromJson(_json(nivelAtividade: raw))
            .toEntity()
            .activityLevel,
        level,
      );
    });
    expect(
      UserProfileDto.fromJson(_json(sexo: 'feminino')).toEntity().sex,
      Sex.female,
    );
    expect(
      UserProfileDto.fromJson(_json(objetivo: 'manter')).toEntity().goal,
      Goal.maintain,
    );
    expect(
      UserProfileDto.fromJson(_json(objetivo: 'ganharMassa')).toEntity().goal,
      Goal.gainMass,
    );
  });

  test('lembrete ausente usa os padrões (desligado, 18:00)', () {
    final json = _json()
      ..remove('lembreteAtivo')
      ..remove('lembreteHorario');
    final profile = UserProfileDto.fromJson(json).toEntity();
    expect(profile.reminderEnabled, isFalse);
    expect(profile.reminderTime, '18:00');
  });

  test('valor de enum desconhecido lança FormatException', () {
    expect(
      () => UserProfileDto.fromJson(_json(objetivo: 'voar')).toEntity(),
      throwsFormatException,
    );
  });
}
