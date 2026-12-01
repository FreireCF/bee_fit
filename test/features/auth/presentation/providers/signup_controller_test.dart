import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/signup_controller.dart';
import 'package:bee_fit/features/profile/data/firestore_profile_repository.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:bee_fit/features/profile/presentation/widgets/profile_form_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_profile_repository.dart';

const _credentials = SignupCredentials(
  name: 'Luis Fernando',
  email: 'luis@email.com',
  password: '12345678',
);

const _data = ProfileFormData(
  name: '',
  sex: Sex.male,
  age: 28,
  weightKg: 72.5,
  heightCm: 175,
  activityLevel: ActivityLevel.sedentary,
  goal: Goal.maintain,
);

void main() {
  late FakeAuthRepository auth;
  late FakeProfileRepository profiles;
  late ProviderContainer container;
  final now = DateTime(2026, 9, 28, 10);

  setUp(() {
    auth = FakeAuthRepository();
    profiles = FakeProfileRepository();
    container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(profiles),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    // Mantém o notifier vivo durante o teste (ele é autoDispose).
    container.listen(signupControllerProvider, (_, _) {});
  });

  SignupController notifier() =>
      container.read(signupControllerProvider.notifier);
  SignupState state() => container.read(signupControllerProvider);

  test('cria a conta e grava users/{uid} com a meta calculada', () async {
    notifier().saveCredentials(_credentials);

    final result = await notifier().submit(_data);

    expect(result, SignupResult.success);
    final profile = profiles.profiles['uid-luis@email.com']!;
    expect(profile.name, 'Luis Fernando');
    expect(profile.email, 'luis@email.com');
    expect(profile.calculatedCalorieGoal, 2020);
    expect(profile.manualCalorieGoal, isNull);
    expect(profile.reminderEnabled, isFalse);
    expect(profile.reminderTime, '18:00');
    expect(profile.createdAt, now);
    expect(profile.updatedAt, now);
    expect(state().submission, isA<AsyncData<void>>());
  });

  test('e-mail em uso: volta ao passo 1 com o erro e sem gravar', () async {
    auth.accounts['luis@email.com'] = 'outra-senha';
    notifier().saveCredentials(_credentials);

    final result = await notifier().submit(_data);

    expect(result, SignupResult.emailInUse);
    expect(state().emailError, 'Este e-mail já está em uso.');
    expect(state().credentials, _credentials, reason: 'dados preservados');
    expect(state().submission.isLoading, isFalse);
    expect(profiles.profiles, isEmpty);
  });

  test('editar o e-mail apaga o erro', () async {
    auth.accounts['luis@email.com'] = 'x';
    notifier().saveCredentials(_credentials);
    await notifier().submit(_data);

    notifier().clearEmailError();
    expect(state().emailError, isNull);
  });

  test('sem rede: erro na submissão, sem erro no campo', () async {
    auth.nextError = const NetworkException();
    notifier().saveCredentials(_credentials);

    final result = await notifier().submit(_data);

    expect(result, SignupResult.failure);
    expect(state().submission.error, isA<NetworkException>());
    expect(state().emailError, isNull);
  });

  test('falha ao gravar o perfil: nova tentativa só grava o perfil', () async {
    profiles.nextSaveError = const NetworkException();
    notifier().saveCredentials(_credentials);

    expect(await notifier().submit(_data), SignupResult.failure);
    expect(auth.createAccountCalls, 1);

    expect(await notifier().submit(_data), SignupResult.success);
    expect(auth.createAccountCalls, 1, reason: 'não cria a conta de novo');
    expect(profiles.profiles, hasLength(1));
  });

  test(
    'modo só-perfil (logado sem perfil): usa o nome do formulário',
    () async {
      auth = FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser);
      container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(auth),
          profileRepositoryProvider.overrideWithValue(profiles),
          clockProvider.overrideWithValue(() => now),
        ],
      );
      container.listen(signupControllerProvider, (_, _) {});

      final result = await notifier().submit(
        const ProfileFormData(
          name: 'Luis F.',
          sex: Sex.female,
          age: 28,
          weightKg: 72.5,
          heightCm: 175,
          activityLevel: ActivityLevel.sedentary,
          goal: Goal.maintain,
        ),
      );

      expect(result, SignupResult.success);
      expect(auth.createAccountCalls, 0);
      final profile = profiles.profiles[FakeAuthRepository.defaultUser.uid]!;
      expect(profile.name, 'Luis F.');
      expect(profile.calculatedCalorieGoal, 1820);
    },
  );

  test('passo 2 sem passo 1 e sem login: volta ao passo 1', () async {
    expect(await notifier().submit(_data), SignupResult.missingCredentials);
    expect(auth.createAccountCalls, 0);
  });
}
