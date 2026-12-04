sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Sem conexão. Verifique sua internet e tente novamente.',
  ]);
}

enum AuthErrorCode {
  invalidCredentials,
  emailAlreadyInUse,
  invalidEmail,
  weakPassword,
  tooManyRequests,
  userDisabled,
  unknown,
}

final class AuthException extends AppException {
  const AuthException(this.code, String message) : super(message);

  factory AuthException.fromCode(AuthErrorCode code) =>
      AuthException(code, messageFor(code));

  final AuthErrorCode code;

  static String messageFor(AuthErrorCode code) => switch (code) {
    AuthErrorCode.invalidCredentials => 'E-mail ou senha incorretos.',
    AuthErrorCode.emailAlreadyInUse => 'Este e-mail já está em uso.',
    AuthErrorCode.invalidEmail => 'E-mail inválido.',
    AuthErrorCode.weakPassword => 'Senha fraca. Use pelo menos 8 caracteres.',
    AuthErrorCode.tooManyRequests =>
      'Muitas tentativas. Aguarde alguns minutos e tente novamente.',
    AuthErrorCode.userDisabled => 'Esta conta foi desativada.',
    AuthErrorCode.unknown => 'Não foi possível entrar. Tente novamente.',
  };
}

final class PermissionException extends AppException {
  const PermissionException([
    super.message = 'Você não tem permissão para acessar estes dados.',
  ]);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Não encontramos esses dados.']);
}

final class ValidationException extends AppException {
  const ValidationException(super.message);
}

enum AiErrorCode { noFood, invalidResponse, timeout, missingKey, invalidKey }

final class AiException extends AppException {
  const AiException(this.code, String message) : super(message);

  factory AiException.fromCode(AiErrorCode code) =>
      AiException(code, messageFor(code));

  final AiErrorCode code;

  static String messageFor(AiErrorCode code) => switch (code) {
    AiErrorCode.noFood =>
      'Não identificamos alimentos. Tente outra foto ou descreva a refeição.',
    AiErrorCode.invalidResponse =>
      'Não conseguimos entender a análise. Tente novamente.',
    AiErrorCode.timeout => 'A análise demorou demais. Tente novamente.',
    AiErrorCode.missingKey =>
      'Análise indisponível: chave da API não configurada',
    AiErrorCode.invalidKey => 'Análise indisponível: chave da API inválida.',
  };
}

final class UnknownException extends AppException {
  const UnknownException([super.message = 'Algo deu errado. Tente novamente.']);
}

String errorMessageOf(Object? error) =>
    error is AppException ? error.message : const UnknownException().message;
