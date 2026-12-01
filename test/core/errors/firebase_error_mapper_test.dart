import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/core/errors/firebase_error_mapper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

AppException _auth(String code) =>
    FirebaseErrorMapper.fromAuth(FirebaseAuthException(code: code));

void main() {
  group('FirebaseAuthException', () {
    test('credenciais inválidas', () {
      for (final code in [
        'invalid-credential',
        'wrong-password',
        'user-not-found',
      ]) {
        final e = _auth(code);
        expect(e, isA<AuthException>());
        expect(
          (e as AuthException).code,
          AuthErrorCode.invalidCredentials,
          reason: code,
        );
        expect(e.message, 'E-mail ou senha incorretos.');
      }
    });

    test('e-mail em uso, senha fraca, muitas tentativas', () {
      expect(
        (_auth('email-already-in-use') as AuthException).code,
        AuthErrorCode.emailAlreadyInUse,
      );
      expect(
        (_auth('weak-password') as AuthException).code,
        AuthErrorCode.weakPassword,
      );
      expect(
        (_auth('too-many-requests') as AuthException).code,
        AuthErrorCode.tooManyRequests,
      );
    });

    test('sem rede vira NetworkException', () {
      expect(_auth('network-request-failed'), isA<NetworkException>());
    });

    test('código desconhecido vira AuthException.unknown', () {
      expect(
        (_auth('qualquer-coisa') as AuthException).code,
        AuthErrorCode.unknown,
      );
    });
  });

  group('FirebaseException', () {
    AppException map(String code) => FirebaseErrorMapper.fromFirebase(
      FirebaseException(plugin: 'cloud_firestore', code: code),
    );

    test('códigos do Firestore', () {
      expect(map('unavailable'), isA<NetworkException>());
      expect(map('permission-denied'), isA<PermissionException>());
      expect(map('not-found'), isA<NotFoundException>());
      expect(map('internal'), isA<UnknownException>());
    });
  });

  test('fromError mantém AppException e embrulha o resto', () {
    const original = NetworkException();
    expect(FirebaseErrorMapper.fromError(original), same(original));
    expect(
      FirebaseErrorMapper.fromError(const FormatException('x')),
      isA<UnknownException>(),
    );
  });

  test('errorMessageOf', () {
    expect(errorMessageOf(const NetworkException('sem rede')), 'sem rede');
    expect(errorMessageOf(Exception()), const UnknownException().message);
  });
}
