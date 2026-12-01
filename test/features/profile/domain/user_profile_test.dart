import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_profile_repository.dart';

void main() {
  test('meta efetiva = calculada quando não há manual', () {
    final profile = sampleProfile();
    expect(profile.effectiveCalorieGoal, 1850);
    expect(profile.hasManualCalorieGoal, isFalse);
  });

  test('meta manual sobrescreve a calculada', () {
    final profile = sampleProfile(manualCalorieGoal: 2100);
    expect(profile.effectiveCalorieGoal, 2100);
    expect(profile.hasManualCalorieGoal, isTrue);
  });

  test('lembrete desligado às 18:00 por padrão', () {
    final profile = sampleProfile();
    expect(profile.reminderEnabled, isFalse);
    expect(profile.reminderTime, '18:00');
  });
}
