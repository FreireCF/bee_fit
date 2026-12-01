import 'package:freezed_annotation/freezed_annotation.dart';

import 'profile_enums.dart';

part 'user_profile.freezed.dart';

/// Perfil do usuário, salvo em `users/{uid}` (spec §4.1, §10.1).
@freezed
abstract class UserProfile with _$UserProfile {
  const UserProfile._();

  const factory UserProfile({
    required String name,
    required String email,
    required Sex sex,
    required int age,
    required double weightKg,
    required int heightCm,
    required ActivityLevel activityLevel,
    required Goal goal,
    required int calculatedCalorieGoal,
    int? manualCalorieGoal,
    @Default(false) bool reminderEnabled,
    @Default(UserProfile.defaultReminderTime) String reminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfile;

  /// Horário padrão do lembrete diário, no formato "HH:mm" (spec §4.8).
  static const String defaultReminderTime = '18:00';

  /// Meta efetiva = manual, se houver; senão, a calculada (spec §4.1).
  int get effectiveCalorieGoal => manualCalorieGoal ?? calculatedCalorieGoal;

  bool get hasManualCalorieGoal => manualCalorieGoal != null;
}
