import 'dart:async';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:bee_fit/features/profile/domain/profile_repository.dart';
import 'package:bee_fit/features/profile/domain/user_profile.dart';

/// Perfil de exemplo para testes.
UserProfile sampleProfile({
  String name = 'Luis Fernando',
  int? manualCalorieGoal,
}) => UserProfile(
  name: name,
  email: 'luis@email.com',
  sex: Sex.male,
  age: 28,
  weightKg: 69,
  heightCm: 174,
  activityLevel: ActivityLevel.moderate,
  goal: Goal.loseWeight,
  calculatedCalorieGoal: 1850,
  manualCalorieGoal: manualCalorieGoal,
  createdAt: DateTime(2026, 3, 2),
  updatedAt: DateTime(2026, 3, 2),
);

/// [ProfileRepository] em memória para testes.
class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository([Map<String, UserProfile>? initial])
    : profiles = {...?initial};

  final Map<String, UserProfile> profiles;
  final _changes = StreamController<String>.broadcast();

  /// Se definido, o próximo `saveProfile` lança este erro.
  AppException? nextSaveError;

  /// Se definido, `watchProfile` emite este erro.
  AppException? watchError;

  @override
  Stream<UserProfile?> watchProfile(String uid) async* {
    final error = watchError;
    if (error != null) throw error;
    yield profiles[uid];
    yield* _changes.stream.where((id) => id == uid).map((id) => profiles[id]);
  }

  @override
  Future<void> saveProfile(String uid, UserProfile profile) async {
    final error = nextSaveError;
    if (error != null) {
      nextSaveError = null;
      throw error;
    }
    profiles[uid] = profile;
    _changes.add(uid);
  }
}
