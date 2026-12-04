import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../profile/domain/user_profile.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../../profile/presentation/widgets/profile_form_controller.dart';
import '../../data/firebase_auth_repository.dart';

part 'signup_controller.freezed.dart';
part 'signup_controller.g.dart';

@freezed
abstract class SignupCredentials with _$SignupCredentials {
  const factory SignupCredentials({
    required String name,
    required String email,
    required String password,
  }) = _SignupCredentials;
}

@freezed
abstract class SignupState with _$SignupState {
  const factory SignupState({
    SignupCredentials? credentials,

    String? emailError,
    @Default(AsyncData<void>(null)) AsyncValue<void> submission,
  }) = _SignupState;
}

enum SignupResult { success, emailInUse, missingCredentials, failure }

@riverpod
class SignupController extends _$SignupController {
  @override
  SignupState build() => const SignupState();

  void saveCredentials(SignupCredentials credentials) {
    state = state.copyWith(credentials: credentials, emailError: null);
  }

  void clearEmailError() {
    if (state.emailError != null) state = state.copyWith(emailError: null);
  }

  Future<SignupResult> submit(ProfileFormData data) async {
    final auth = ref.read(authRepositoryProvider);
    final credentials = state.credentials;
    if (credentials == null && auth.currentUser == null) {
      return SignupResult.missingCredentials;
    }
    state = state.copyWith(submission: const AsyncLoading());

    try {
      final user =
          auth.currentUser ??
          await auth.createAccount(
            name: credentials!.name,
            email: credentials.email,
            password: credentials.password,
          );

      final calculator = ref.read(calorieGoalCalculatorProvider);
      final now = ref.read(clockProvider)();
      final profile = UserProfile(
        name: credentials?.name ?? data.name,
        email: user.email,
        sex: data.sex,
        age: data.age,
        weightKg: data.weightKg,
        heightCm: data.heightCm,
        activityLevel: data.activityLevel,
        goal: data.goal,
        calculatedCalorieGoal: calculator.calculate(
          sex: data.sex,
          age: data.age,
          weightKg: data.weightKg,
          heightCm: data.heightCm,
          activityLevel: data.activityLevel,
          goal: data.goal,
        ),
        createdAt: now,
        updatedAt: now,
      );
      await ref.read(profileRepositoryProvider).saveProfile(user.uid, profile);

      if (ref.mounted) {
        state = state.copyWith(submission: const AsyncData(null));
      }
      return SignupResult.success;
    } on AuthException catch (e, st) {
      if (e.code == AuthErrorCode.emailAlreadyInUse) {
        if (ref.mounted) {
          state = state.copyWith(
            emailError: e.message,
            submission: const AsyncData(null),
          );
        }
        return SignupResult.emailInUse;
      }
      _fail(e, st);
      return SignupResult.failure;
    } on AppException catch (e, st) {
      _fail(e, st);
      return SignupResult.failure;
    }
  }

  void _fail(AppException error, StackTrace stackTrace) {
    if (ref.mounted) {
      state = state.copyWith(submission: AsyncError(error, stackTrace));
    }
  }
}
