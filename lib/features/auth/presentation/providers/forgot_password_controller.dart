import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/firebase_auth_repository.dart';

part 'forgot_password_controller.g.dart';

/// Envio do e-mail de redefinição de senha (T03, spec §4.10).
///
/// O estado é `true` depois do envio. Para não revelar quais e-mails têm
/// conta, erros de credencial também resultam em `true` (mensagem neutra).
/// Só falhas de rede e excesso de tentativas viram erro.
@riverpod
class ForgotPasswordController extends _$ForgotPasswordController {
  @override
  FutureOr<bool> build() => false;

  Future<void> send(String email) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      try {
        await ref.read(authRepositoryProvider).sendPasswordResetEmail(email);
      } on AuthException catch (e) {
        if (e.code == AuthErrorCode.tooManyRequests) rethrow;
      }
      return true;
    });
    if (ref.mounted) state = result;
  }
}
