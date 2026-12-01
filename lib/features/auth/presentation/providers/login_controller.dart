import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/firebase_auth_repository.dart';

part 'login_controller.g.dart';

/// Login por e-mail e senha (T02). Em caso de sucesso, o redirect leva à
/// Home; o erro fica no estado para a tela mostrar o SnackBar.
@riverpod
class LoginController extends _$LoginController {
  @override
  FutureOr<void> build() {}

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref
          .read(authRepositoryProvider)
          .signIn(email: email, password: password),
    );
    if (ref.mounted) state = result;
  }
}
