/// Configuração injetada na compilação com
/// `flutter run --dart-define-from-file=env.json` (spec §10.5).
///
/// A chave nunca é escrita no código: ela só existe no `env.json` local,
/// que está no `.gitignore`.
abstract final class Env {
  static const String anthropicApiKey = String.fromEnvironment(
    'ANTHROPIC_API_KEY',
  );

  /// `false` quando o app foi compilado sem a chave. Nesse caso, a análise
  /// por IA fica indisponível e o resto do app continua funcionando.
  static bool get hasAnthropicApiKey => anthropicApiKey.isNotEmpty;
}
