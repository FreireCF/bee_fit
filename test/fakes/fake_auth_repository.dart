import 'dart:async';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/auth/domain/auth_repository.dart';
import 'package:bee_fit/features/auth/domain/auth_user.dart';

/// [AuthRepository] em memória para testes.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({AuthUser? signedInAs}) : _user = signedInAs;

  static const AuthUser defaultUser = AuthUser(
    uid: 'uid-1',
    email: 'luis@email.com',
    displayName: 'Luis Fernando',
  );

  final _changes = StreamController<AuthUser?>.broadcast();
  AuthUser? _user;

  /// Contas existentes: e-mail → senha.
  final Map<String, String> accounts = {};

  /// Se definido, a próxima chamada lança este erro.
  AppException? nextError;

  int createAccountCalls = 0;
  final List<String> passwordResetEmails = [];

  void _throwIfNeeded() {
    final error = nextError;
    if (error != null) {
      nextError = null;
      throw error;
    }
  }

  void _emit(AuthUser? user) {
    _user = user;
    _changes.add(user);
  }

  @override
  Stream<AuthUser?> authStateChanges() async* {
    yield _user;
    yield* _changes.stream;
  }

  @override
  AuthUser? get currentUser => _user;

  @override
  Future<void> signIn({required String email, required String password}) async {
    _throwIfNeeded();
    if (accounts[email] != password) {
      throw AuthException.fromCode(AuthErrorCode.invalidCredentials);
    }
    _emit(AuthUser(uid: 'uid-$email', email: email));
  }

  @override
  Future<AuthUser> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    createAccountCalls++;
    _throwIfNeeded();
    if (accounts.containsKey(email)) {
      throw AuthException.fromCode(AuthErrorCode.emailAlreadyInUse);
    }
    accounts[email] = password;
    final user = AuthUser(uid: 'uid-$email', email: email, displayName: name);
    _emit(user);
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    _throwIfNeeded();
    passwordResetEmails.add(email);
  }

  @override
  Future<void> signOut() async {
    _throwIfNeeded();
    _emit(null);
  }
}
