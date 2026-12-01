import 'auth_user.dart';

/// Autenticação por e-mail e senha (spec §4.10).
///
/// Erros chegam como `AuthException` ou `NetworkException`.
abstract interface class AuthRepository {
  /// Emite o usuário logado (ou `null`) a cada mudança de sessão.
  Stream<AuthUser?> authStateChanges();

  AuthUser? get currentUser;

  Future<void> signIn({required String email, required String password});

  /// Cria a conta e já deixa o usuário logado.
  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> signOut();
}
