import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_step1_screen.dart';
import '../../features/auth/presentation/screens/signup_step2_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/profile/presentation/providers/profile_providers.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import 'app_routes.dart';
import 'auth_redirect.dart';
import 'placeholder_screen.dart';
import 'scaffold_with_nav_bar.dart';

part 'app_router.g.dart';

/// Situação atual de sessão e perfil, lida dos providers.
AuthStatus readAuthStatus(Ref ref) {
  final auth = ref.read(authStateProvider);
  if (!auth.hasValue && !auth.hasError) return AuthStatus.loading;
  if (auth.value == null) return AuthStatus.signedOut;

  final profile = ref.read(userProfileProvider);
  if (profile.value != null) return AuthStatus.ready;
  // Erro ao ler o perfil: segue para o app, onde a tela mostra o
  // BeeErrorState com "Tentar novamente".
  if (profile.hasError) return AuthStatus.ready;
  if (profile.isLoading || !profile.hasValue) return AuthStatus.profileLoading;
  return AuthStatus.needsProfile;
}

/// Router do app (spec §5): redirect central de auth, shell de 4 abas com
/// uma pilha por aba e as rotas de refeição no navigator raiz.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  // Reavalia o redirect sempre que a sessão ou o perfil mudam.
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);
  ref.listen(userProfileProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) =>
        authRedirect(readAuthStatus(ref), state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupStep1Screen(),
        routes: [
          GoRoute(
            path: AppRoutes.signupDataSegment,
            builder: (context, state) => const SignupStep2Screen(),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNavBar(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => PlaceholderScreen(
                  title: 'BeeFit',
                  isTabRoot: true,
                  actions: [
                    PlaceholderAction(
                      'Registrar refeição',
                      (c) => c.push(AppRoutes.newMeal),
                    ),
                    PlaceholderAction(
                      'Registrar treino',
                      (c) => c.go(AppRoutes.workouts),
                    ),
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.meals,
                builder: (context, state) => PlaceholderScreen(
                  title: 'Histórico de refeições',
                  isTabRoot: true,
                  actions: [
                    PlaceholderAction(
                      'Registrar refeição',
                      (c) => c.push(AppRoutes.newMeal),
                    ),
                    PlaceholderAction(
                      'Editar refeição (exemplo)',
                      (c) => c.push(AppRoutes.editMeal('exemplo')),
                    ),
                  ],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.workouts,
                builder: (context, state) => PlaceholderScreen(
                  title: 'Treinos',
                  isTabRoot: true,
                  actions: [
                    PlaceholderAction(
                      'Iniciar treino',
                      (c) => c.push(AppRoutes.session),
                    ),
                    PlaceholderAction(
                      'Cardio',
                      (c) => c.push(AppRoutes.cardio),
                    ),
                    PlaceholderAction(
                      'Progresso',
                      (c) => c.push(AppRoutes.progressOf()),
                    ),
                  ],
                ),
                routes: [
                  // Declarada antes de `sessao` para que o Resumo fique
                  // direto sobre Treinos: `go` tira a Sessão da pilha.
                  GoRoute(
                    path: AppRoutes.sessionSummarySegment,
                    builder: (context, state) => PlaceholderScreen(
                      title: 'Resumo do treino',
                      actions: [
                        PlaceholderAction(
                          'Concluir',
                          (c) => c.go(AppRoutes.workouts),
                        ),
                      ],
                    ),
                  ),
                  GoRoute(
                    path: AppRoutes.sessionSegment,
                    builder: (context, state) => PlaceholderScreen(
                      title: 'Sessão de treino',
                      actions: [
                        PlaceholderAction(
                          'Exercício (exemplo)',
                          (c) => c.push(AppRoutes.exercise('supino_reto')),
                        ),
                        PlaceholderAction(
                          'Finalizar treino',
                          (c) => c.go(AppRoutes.sessionSummary),
                        ),
                      ],
                    ),
                    routes: [
                      GoRoute(
                        path: AppRoutes.exerciseSegment,
                        builder: (context, state) {
                          final id = state.pathParameters[AppRoutes.idParam]!;
                          return PlaceholderScreen(
                            title: 'Exercício',
                            details: 'id: $id',
                            actions: [
                              PlaceholderAction(
                                'Progresso',
                                (c) => c.push(AppRoutes.progressOf(id)),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                  GoRoute(
                    path: AppRoutes.cardioSegment,
                    builder: (context, state) =>
                        const PlaceholderScreen(title: 'Registrar cardio'),
                  ),
                  GoRoute(
                    path: AppRoutes.progressSegment,
                    builder: (context, state) {
                      final id =
                          state.uri.queryParameters[AppRoutes.exerciseQuery];
                      return PlaceholderScreen(
                        title: 'Progresso',
                        details: 'exercício: ${id ?? '(mais recente)'}',
                        actions: [
                          PlaceholderAction(
                            'Ver tudo',
                            (c) => c.push(
                              AppRoutes.progressHistoryOf(id ?? 'supino_reto'),
                            ),
                          ),
                        ],
                      );
                    },
                    routes: [
                      GoRoute(
                        path: AppRoutes.progressHistorySegment,
                        builder: (context, state) => PlaceholderScreen(
                          title: 'Histórico do exercício',
                          details:
                              'exercício: '
                              '${state.uri.queryParameters[AppRoutes.exerciseQuery]}',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.editProfileSegment,
                    builder: (context, state) =>
                        const PlaceholderScreen(title: 'Editar dados'),
                  ),
                  GoRoute(
                    path: AppRoutes.remindersSegment,
                    builder: (context, state) =>
                        const PlaceholderScreen(title: 'Lembretes'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.newMeal,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return PlaceholderScreen(
            title: 'Adicionar refeição',
            details:
                'tipo: ${q[AppRoutes.mealTypeQuery] ?? '-'} · '
                'data: ${q[AppRoutes.dateQuery] ?? '-'}',
          );
        },
      ),
      GoRoute(
        path: AppRoutes.editMealPattern,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => PlaceholderScreen(
          title: 'Editar refeição',
          details: 'id: ${state.pathParameters[AppRoutes.idParam]}',
        ),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}
