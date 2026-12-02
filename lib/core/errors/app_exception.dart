/// Erros do app com mensagem em pt-BR pronta para exibir (spec §7.4).
///
/// A camada `data` converte exceções de Firebase, HTTP e parse em uma
/// destas classes. A UI mostra [message] em `BeeErrorState` ou SnackBar.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Sem conexão ou servidor indisponível.
final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Sem conexão. Verifique sua internet e tente novamente.',
  ]);
}

/// Motivos de falha de autenticação, independentes do Firebase.
enum AuthErrorCode {
  invalidCredentials,
  emailAlreadyInUse,
  invalidEmail,
  weakPassword,
  tooManyRequests,
  userDisabled,
  unknown,
}

/// Falha de login, cadastro ou redefinição de senha.
final class AuthException extends AppException {
  const AuthException(this.code, String message) : super(message);

  /// Cria a exceção com a mensagem padrão do [code].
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

/// O usuário não tem permissão para acessar o dado.
final class PermissionException extends AppException {
  const PermissionException([
    super.message = 'Você não tem permissão para acessar estes dados.',
  ]);
}

/// O dado pedido não existe.
final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Não encontramos esses dados.']);
}

/// Dado inválido para a regra de negócio.
final class ValidationException extends AppException {
  const ValidationException(super.message);
}

/// Motivos de falha da análise de refeição por IA (spec §10.4, §10.5).
enum AiErrorCode { noFood, invalidResponse, timeout, missingKey, invalidKey }

/// Falha da análise de refeição por IA.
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

/// Qualquer outro erro.
final class UnknownException extends AppException {
  const UnknownException([super.message = 'Algo deu errado. Tente novamente.']);
}

/// Mensagem pronta para a UI a partir de qualquer erro.
String errorMessageOf(Object? error) =>
    error is AppException ? error.message : const UnknownException().message;
