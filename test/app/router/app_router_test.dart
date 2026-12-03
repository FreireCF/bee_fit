import 'dart:async';

import 'package:bee_fit/app/app.dart';
import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/features/home/presentation/screens/home_screen.dart';
import 'package:bee_fit/core/design_system/widgets/bee_bottom_nav.dart';
import 'package:bee_fit/features/auth/domain/auth_user.dart';
import 'package:bee_fit/features/auth/presentation/screens/login_screen.dart';
import 'package:bee_fit/features/auth/presentation/screens/splash_screen.dart';
import 'package:bee_fit/features/meals/presentation/screens/meal_form_screen.dart';
import 'package:bee_fit/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../fakes/fake_auth_repository.dart';
import '../../fakes/fake_profile_repository.dart';
import '../../fakes/fake_workout_repository.dart';
import '../../fakes/test_catalog.dart';
import '../../helpers/finders.dart' show scrollTo;
import '../../helpers/test_app.dart';

/// Sessão que nunca termina de carregar.
class _LoadingAuthRepository extends FakeAuthRepository {
  @override
  Stream<AuthUser?> authStateChanges() => StreamController<AuthUser?>().stream;
}

/// Logado, com uma sessão de Peito em andamento.
TestApp _withSession({bool doneSet = false}) => TestApp.signedIn(
  workouts: FakeWorkoutRepository(active: samplePeitoSession(doneSet: doneSet)),
);

/// Na T12, abre a sessão em andamento e entra no supino.
Future<void> _openExercise(WidgetTester tester) async {
  await _tapText(tester, 'Continuar treino');
  await _tapText(tester, 'Exercício supino');
}

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(BeeBottomNav), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String label) async {
  await scrollTo(tester, find.text(label));
  final finder = find.text(label).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _systemBack(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

void main() {
  group('redirect central (spec §5.2)', () {
    testWidgets('sessão carregando: Splash, sem barra inferior', (
      tester,
    ) async {
      final app = TestApp(auth: _LoadingAuthRepository());
      await app.pump(tester, settle: false);
      expect(app.location, AppRoutes.splash);
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(BeeBottomNav), findsNothing);
    });

    testWidgets('sem login → Login', (tester) async {
      final app = TestApp();
      await app.pump(tester);
      expect(app.location, AppRoutes.login);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('sem login, rota do app → Login', (tester) async {
      final app = TestApp();
      await app.pump(tester, start: AppRoutes.workouts);
      expect(app.location, AppRoutes.login);
    });

    testWidgets('logado com perfil → Início', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester);
      expect(app.location, AppRoutes.home);
    });

    testWidgets('logado não acessa telas de auth', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.signup);
      expect(app.location, AppRoutes.home);
    });

    testWidgets('logado sem perfil → passo 2 do cadastro', (tester) async {
      final app = TestApp(
        auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
      );
      await app.pump(tester, start: AppRoutes.profile);
      expect(app.location, AppRoutes.signupData);
    });

    testWidgets('depois do login não há como voltar ao Login', (tester) async {
      final app = TestApp();
      app.auth.accounts['luis@email.com'] = '12345678';
      app.profiles.profiles['uid-luis@email.com'] = sampleProfile();
      await app.pump(tester);

      await tester.enterText(find.byType(EditableText).at(0), 'luis@email.com');
      await tester.enterText(find.byType(EditableText).at(1), '12345678');
      await _tapText(tester, 'Entrar');

      expect(app.location, AppRoutes.home);
      expect(app.router.canPop(), isFalse);
    });

    testWidgets('depois de sair não há como voltar ao app', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.profile);
      expect(find.byType(ProfileScreen), findsOneWidget);

      await _tapText(tester, 'Sair da conta');
      await _tapText(tester, 'Sair');

      expect(app.location, AppRoutes.login);
      expect(app.router.canPop(), isFalse);
      expect(find.byType(BeeBottomNav), findsNothing);
    });
  });

  group('abas', () {
    testWidgets('navega pelas 4 abas', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);

      await _tapTab(tester, 'Refeições');
      expect(app.location, AppRoutes.meals);
      await _tapTab(tester, 'Treinos');
      expect(app.location, AppRoutes.workouts);
      await _tapTab(tester, 'Perfil');
      expect(app.location, AppRoutes.profile);
      await _tapTab(tester, 'Início');
      expect(app.location, AppRoutes.home);
    });

    testWidgets('trocar de aba preserva a pilha de cada aba', (tester) async {
      final app = _withSession();
      await app.pump(tester, start: AppRoutes.workouts);
      await _tapText(tester, 'Continuar treino');
      expect(app.location, AppRoutes.session);

      await _tapTab(tester, 'Refeições');
      expect(app.location, AppRoutes.meals);

      await _tapTab(tester, 'Treinos');
      expect(app.location, AppRoutes.session);
    });

    testWidgets('tocar na aba ativa volta para a raiz dela', (tester) async {
      final app = _withSession();
      await app.pump(tester, start: AppRoutes.workouts);
      await _openExercise(tester);
      expect(app.location, AppRoutes.exercise('supino'));

      await _tapTab(tester, 'Treinos');
      expect(app.location, AppRoutes.workouts);
    });

    for (final root in [
      AppRoutes.meals,
      AppRoutes.workouts,
      AppRoutes.profile,
    ]) {
      testWidgets('voltar do Android na raiz de $root vai para Início', (
        tester,
      ) async {
        final app = TestApp.signedIn();
        await app.pump(tester, start: root);
        await _systemBack(tester);
        expect(app.location, AppRoutes.home);
      });
    }

    testWidgets('voltar do Android na raiz de Início fecha o app', (
      tester,
    ) async {
      final calls = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          calls.add(call.method);
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      await _systemBack(tester);

      expect(calls, contains('SystemNavigator.pop'));
      expect(app.location, AppRoutes.home);
    });

    testWidgets('voltar numa tela empilhada volta dentro da aba', (
      tester,
    ) async {
      final app = _withSession();
      await app.pump(tester, start: AppRoutes.workouts);
      await _openExercise(tester);

      await _systemBack(tester);
      expect(app.location, AppRoutes.session);
      await _systemBack(tester);
      expect(app.location, AppRoutes.workouts);
    });
  });

  group('regras de retorno (spec §6)', () {
    testWidgets('Finalizar → Resumo tira a Sessão da pilha', (tester) async {
      final app = _withSession(doneSet: true);
      await app.pump(tester, start: AppRoutes.workouts);
      await _tapText(tester, 'Continuar treino');
      await _tapText(tester, 'Finalizar');
      // Exercícios sem série: confirmação.
      await _tapText(tester, 'Finalizar');
      expect(app.location, AppRoutes.sessionSummary);

      await _systemBack(tester);
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('Progresso aberto pelo Exercício volta ao Exercício', (
      tester,
    ) async {
      final app = _withSession();
      await app.pump(tester, start: AppRoutes.workouts);
      await _openExercise(tester);
      await _tapText(tester, 'Progresso');
      expect(app.location, AppRoutes.progressOf('supino'));

      await _systemBack(tester);
      expect(app.location, AppRoutes.exercise('supino'));
    });

    testWidgets('Progresso aberto por Treinos volta a Treinos', (tester) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.workouts);
      await tester.tap(find.bySemanticsLabel('Progresso'));
      await tester.pumpAndSettle();
      expect(app.location, AppRoutes.progress);

      await _systemBack(tester);
      expect(app.location, AppRoutes.workouts);
    });

    testWidgets('Adicionar refeição: sem barra inferior e volta à origem', (
      tester,
    ) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      await _tapText(tester, 'Registrar refeição');
      expect(app.location, AppRoutes.newMeal);
      expect(find.byType(BeeBottomNav), findsNothing);

      await _systemBack(tester);
      expect(app.location, AppRoutes.home);
      expect(find.byType(BeeBottomNav), findsOneWidget);
    });

    testWidgets('Adicionar refeição pelo Histórico volta ao Histórico', (
      tester,
    ) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.meals);
      await _tapText(tester, 'Registrar refeição');
      expect(find.byType(BeeBottomNav), findsNothing);

      await _systemBack(tester);
      expect(app.location, AppRoutes.meals);
    });

    testWidgets('Registrar treino na Home troca para a aba Treinos', (
      tester,
    ) async {
      final app = TestApp.signedIn();
      await app.pump(tester, start: AppRoutes.home);
      await _tapText(tester, 'Registrar treino');
      expect(app.location, AppRoutes.workouts);

      await _systemBack(tester);
      expect(app.location, AppRoutes.home);
    });
  });

  group('todas as rotas da §5.1 existem', () {
    final withNav = <String>[
      AppRoutes.home,
      AppRoutes.meals,
      AppRoutes.workouts,
      AppRoutes.session,
      AppRoutes.exercise('supino_reto'),
      AppRoutes.sessionSummary,
      AppRoutes.cardio,
      AppRoutes.progressOf('supino_reto'),
      AppRoutes.progressHistoryOf('supino_reto'),
      AppRoutes.profile,
      AppRoutes.editProfile,
      AppRoutes.reminders,
    ];
    final mealRoutes = <String>[
      AppRoutes.newMealWith(mealType: 'almoco', date: DateTime(2026, 9, 3)),
      AppRoutes.editMeal('abc'),
    ];
    final authRoutes = <String>[
      AppRoutes.login,
      AppRoutes.forgotPassword,
      AppRoutes.signup,
      AppRoutes.signupData,
    ];

    for (final path in withNav) {
      testWidgets('$path (com barra inferior)', (tester) async {
        final app = TestApp.signedIn();
        await app.pump(tester, start: path);
        expect(app.location, path);
        expect(find.byType(BeeBottomNav), findsOneWidget);
      });
    }

    for (final path in mealRoutes) {
      testWidgets('$path (sem barra inferior)', (tester) async {
        final app = TestApp.signedIn();
        await app.pump(tester, start: path);
        expect(app.location, path);
        expect(find.byType(MealFormScreen), findsOneWidget);
        expect(find.byType(BeeBottomNav), findsNothing);
      });
    }

    for (final path in authRoutes) {
      testWidgets('$path (sem login, sem barra inferior)', (tester) async {
        final app = TestApp();
        await app.pump(tester, start: path);
        expect(app.location, path);
        expect(find.byType(BeeBottomNav), findsNothing);
      });
    }
  });

  testWidgets('localização pt-BR', (tester) async {
    final app = TestApp.signedIn();
    await app.pump(tester, start: AppRoutes.home);
    final context = tester.element(find.byType(HomeScreen));
    expect(Localizations.localeOf(context), BeeFitApp.locale);
  });
}
