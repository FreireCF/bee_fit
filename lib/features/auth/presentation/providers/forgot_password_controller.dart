import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/firebase_auth_repository.dart';

part 'forgot_password_controller.g.dart';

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
