import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/app/router/auth_redirect.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const authRoutes = [
    AppRoutes.login,
    AppRoutes.forgotPassword,
    AppRoutes.signup,
    AppRoutes.signupData,
  ];
  const appRoutes = [AppRoutes.home, AppRoutes.profile, AppRoutes.session];

  test('auth carregando → Splash', () {
    for (final r in [...authRoutes, ...appRoutes]) {
      expect(authRedirect(AuthStatus.loading, r), AppRoutes.splash);
    }
    expect(authRedirect(AuthStatus.loading, AppRoutes.splash), isNull);
  });

  test('sem login: rotas públicas liberadas, o resto vai para o Login', () {
    for (final r in authRoutes) {
      expect(authRedirect(AuthStatus.signedOut, r), isNull, reason: r);
    }
    for (final r in [...appRoutes, AppRoutes.splash]) {
      expect(authRedirect(AuthStatus.signedOut, r), AppRoutes.login);
    }
  });

  test('logado com perfil: Splash e telas de auth vão para o Início', () {
    for (final r in [AppRoutes.splash, ...authRoutes]) {
      expect(authRedirect(AuthStatus.ready, r), AppRoutes.home, reason: r);
    }
    for (final r in appRoutes) {
      expect(authRedirect(AuthStatus.ready, r), isNull);
    }
  });

  test('logado sem perfil: tudo vai para o passo 2', () {
    for (final r in [AppRoutes.splash, ...appRoutes, AppRoutes.login]) {
      expect(authRedirect(AuthStatus.needsProfile, r), AppRoutes.signupData);
    }
    expect(authRedirect(AuthStatus.needsProfile, AppRoutes.signupData), isNull);
  });

  test('perfil carregando: mantém a tela atual', () {
    for (final r in [AppRoutes.splash, AppRoutes.login, AppRoutes.signupData]) {
      expect(authRedirect(AuthStatus.profileLoading, r), isNull);
    }
  });
}
