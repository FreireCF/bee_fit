import 'app_routes.dart';

/// Situação de sessão e perfil que o redirect central observa.
enum AuthStatus {
  /// Sessão do Firebase ainda não verificada.
  loading,
  signedOut,

  /// Logado, perfil ainda carregando.
  profileLoading,

  /// Logado, sem documento de perfil (spec §5.2, caso raro).
  needsProfile,

  /// Logado e com perfil.
  ready,
}

/// Regras da guarda de rotas (spec §5.2). Retorna o destino ou `null` para
/// manter a rota pedida.
///
/// [location] é o caminho sem query (`GoRouterState.matchedLocation`).
String? authRedirect(AuthStatus status, String location) {
  final isPublic = AppRoutes.publicRoutes.contains(location);
  return switch (status) {
    AuthStatus.loading =>
      location == AppRoutes.splash ? null : AppRoutes.splash,
    AuthStatus.signedOut => isPublic ? null : AppRoutes.login,
    // Mantém a tela atual (Splash, Login ou passo 2) até o perfil chegar.
    AuthStatus.profileLoading => null,
    AuthStatus.needsProfile =>
      location == AppRoutes.signupData ? null : AppRoutes.signupData,
    AuthStatus.ready =>
      isPublic || location == AppRoutes.splash ? AppRoutes.home : null,
  };
}
