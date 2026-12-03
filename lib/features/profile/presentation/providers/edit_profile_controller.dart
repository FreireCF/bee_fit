import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_profile_repository.dart';
import '../widgets/profile_form_controller.dart';
import 'profile_providers.dart';

part 'edit_profile_controller.g.dart';

/// Salva a T21 (spec §4.8): recalcula `metaKcalCalculada` e grava ou apaga
/// a meta manual.
@riverpod
class EditProfileController extends _$EditProfileController {
  @override
  FutureOr<void> build() {}

  /// [manualCalorieGoal] `null` volta ao cálculo automático. Devolve `true`
  /// se salvou.
  Future<bool> save(ProfileFormData data, {int? manualCalorieGoal}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final uid = ref.read(authStateProvider).value?.uid;
      if (uid == null) throw const PermissionException();
      final manual = manualCalorieGoal;
      final error = manual == null
          ? null
          : Validators.manualCalorieGoal('$manual');
      if (error != null) throw ValidationException(error);
      final profile = await ref.read(userProfileProvider.future);
      if (profile == null) throw const NotFoundException();
      final calculated = ref
          .read(calorieGoalCalculatorProvider)
          .calculate(
            sex: data.sex,
            age: data.age,
            weightKg: data.weightKg,
            heightCm: data.heightCm,
            activityLevel: data.activityLevel,
            goal: data.goal,
          );
      await ref
          .read(profileRepositoryProvider)
          .saveProfile(
            uid,
            profile.copyWith(
              name: data.name,
              sex: data.sex,
              age: data.age,
              weightKg: data.weightKg,
              heightCm: data.heightCm,
              activityLevel: data.activityLevel,
              goal: data.goal,
              calculatedCalorieGoal: calculated,
              manualCalorieGoal: manual,
              updatedAt: ref.read(clockProvider)(),
            ),
          );
    });
    if (ref.mounted) state = result;
    return !result.hasError;
  }
}
