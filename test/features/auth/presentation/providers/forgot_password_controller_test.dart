import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/forgot_password_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';

void main() {
  late FakeAuthRepository auth;
  late ProviderContainer container;

  setUp(() {
    auth = FakeAuthRepository();
    container = ProviderContainer.test(
      overrides: [authRepositoryProvider.overrideWithValue(auth)],
    );
    container.listen(forgotPasswordControllerProvider, (_, _) {});
  });

  Future<AsyncValue<bool>> send(String email) async {
    await container.read(forgotPasswordControllerProvider.notifier).send(email);
    return container.read(forgotPasswordControllerProvider);
  }

  test('envia o e-mail e marca como enviado', () async {
    final state = await send('luis@email.com');
    expect(state.value, isTrue);
    expect(auth.passwordResetEmails, ['luis@email.com']);
  });

  test('e-mail sem conta: mesma resposta neutra', () async {
    auth.nextError = AuthException.fromCode(AuthErrorCode.invalidCredentials);
    final state = await send('ninguem@email.com');
    expect(state.value, isTrue);
    expect(state.hasError, isFalse);
  });

  test('sem rede e muitas tentativas viram erro', () async {
    auth.nextError = const NetworkException();
    expect((await send('a@b.com')).error, isA<NetworkException>());

    auth.nextError = AuthException.fromCode(AuthErrorCode.tooManyRequests);
    expect((await send('a@b.com')).error, isA<AuthException>());
  });
}
