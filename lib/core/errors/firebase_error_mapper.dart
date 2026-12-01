import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'app_exception.dart';

/// Converte erros do Firebase em [AppException] (spec §7.4).
abstract final class FirebaseErrorMapper {
  /// Códigos de `FirebaseAuthException` → [AppException].
  static AppException fromAuth(FirebaseAuthException e) {
    final code = switch (e.code) {
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' ||
      'INVALID_LOGIN_CREDENTIALS' => AuthErrorCode.invalidCredentials,
      'email-already-in-use' => AuthErrorCode.emailAlreadyInUse,
      'invalid-email' => AuthErrorCode.invalidEmail,
      'weak-password' => AuthErrorCode.weakPassword,
      'too-many-requests' => AuthErrorCode.tooManyRequests,
      'user-disabled' => AuthErrorCode.userDisabled,
      'network-request-failed' => null,
      _ => AuthErrorCode.unknown,
    };
    if (code == null) return const NetworkException();
    return AuthException.fromCode(code);
  }

  /// Códigos de `FirebaseException` (Firestore etc.) → [AppException].
  static AppException fromFirebase(FirebaseException e) {
    if (e is FirebaseAuthException) return fromAuth(e);
    return switch (e.code) {
      'unavailable' || 'deadline-exceeded' => const NetworkException(),
      'permission-denied' || 'unauthenticated' => const PermissionException(),
      'not-found' => const NotFoundException(),
      _ => const UnknownException(),
    };
  }

  /// Qualquer erro → [AppException]. Erros inesperados são logados em debug.
  static AppException fromError(Object error, [StackTrace? stackTrace]) {
    if (error is AppException) return error;
    if (error is FirebaseException) return fromFirebase(error);
    debugPrint('Erro inesperado: $error\n$stackTrace');
    return const UnknownException();
  }
}
