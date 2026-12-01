import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../profile/data/firestore_profile_repository.dart';
import '../../../profile/domain/user_profile.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../../profile/presentation/widgets/profile_form_controller.dart';
import '../../data/firebase_auth_repository.dart';

part 'signup_controller.freezed.dart';
part 'signup_controller.g.dart';

/// Nome, e-mail e senha do passo 1, guardados até o passo 2.
@freezed
abstract class SignupCredentials with _$SignupCredentials {
  const factory SignupCredentials({
    required String name,
    required String email,
    required String password,
  }) = _SignupCredentials;
}

/// Estado do cadastro em 2 passos (T04 e T05).
@freezed
abstract class SignupState with _$SignupState {
  const factory SignupState({
    SignupCredentials? credentials,

    /// Erro do Firebase para mostrar no campo de e-mail do passo 1.
    String? emailError,
    @Default(AsyncData<void>(null)) AsyncValue<void> submission,
  }) = _SignupState;
}

/// Resultado de [SignupController.submit].
enum SignupResult {
  success,

  /// Volta ao passo 1 com o erro no campo de e-mail.
  emailInUse,

  /// Passo 2 aberto sem o passo 1 (e sem login): volta ao passo 1.
  missingCredentials,
  failure,
}

/// Cadastro (spec §4.10): o passo 1 só valida localmente; "Criar conta" no
/// passo 2 cria a conta e grava `users/{uid}` com as metas.
///
/// Se o usuário já estiver logado sem perfil (falha entre criar a conta e
/// gravar o perfil, spec §5.2), o passo 2 só grava o perfil.
@riverpod
class SignupController extends _$SignupController {
  @override
  SignupState build() => const SignupState();

  void saveCredentials(SignupCredentials credentials) {
    state = state.copyWith(credentials: credentials, emailError: null);
  }

  /// Apaga o erro do e-mail quando o usuário edita o campo.
  void clearEmailError() {
    if (state.emailError != null) state = state.copyWith(emailError: null);
  }

  /// O nome vem do passo 1; no modo só-perfil, de [data].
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
