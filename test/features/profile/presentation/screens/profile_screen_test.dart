import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/widgets/bee_error_state.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_meal_repositories.dart';
import '../../../../fakes/fake_profile_repository.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

void main() {
  testWidgets('mostra os dados reais do perfil', (tester) async {
    useSmallPhone(tester);
    final app = TestApp.signedIn();
    await app.pump(tester, start: AppRoutes.profile);

    expect(find.text('Seu perfil'), findsOneWidget);
    expect(find.text('LF'), findsOneWidget);
    expect(find.text('Luis Fernando'), findsOneWidget);
    expect(find.text('Membro desde 2 de março de 2026'), findsOneWidget);
    expect(find.text('28 anos'), findsOneWidget);
    expect(find.text('1,74 m'), findsOneWidget);
    expect(find.text('69 kg'), findsOneWidget);
    expect(find.text('Meta calórica atual'), findsOneWidget);
    expect(find.text('1.850'), findsOneWidget);
    expect(find.text('Definida manualmente'), findsNothing);
    await scrollTo(tester, find.text('Sair da conta'));
    expect(find.text('Editar dados'), findsOneWidget);
    expect(find.text('Lembretes'), findsOneWidget);
    expect(find.text('Sair da conta'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('meta manual aparece no lugar da calculada', (tester) async {
    final app = TestApp(
      auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
      profiles: FakeProfileRepository({
        FakeAuthRepository.defaultUser.uid: sampleProfile(
          manualCalorieGoal: 2100,
        ),
      }),
    );
    await app.pump(tester, start: AppRoutes.profile);

    expect(find.text('2.100'), findsOneWidget);
    expect(find.text('Definida manualmente'), findsOneWidget);
  });

  testWidgets('Editar dados e Lembretes empilham na aba Perfil', (
    tester,
  ) async {
    final app = TestApp.signedIn();
    await app.pump(tester, start: AppRoutes.profile);

    await tapText(tester, 'Editar dados');
    expect(app.location, AppRoutes.editProfile);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    await tapText(tester, 'Lembretes');
    expect(app.location, AppRoutes.reminders);
  });

  testWidgets('cancelar "Sair da conta?" mantém o usuário logado', (
    tester,
  ) async {
    final app = TestApp.signedIn();
    await app.pump(tester, start: AppRoutes.profile);

    await tapText(tester, 'Sair da conta');
    expect(find.text('Sair da conta?'), findsOneWidget);
    await tapText(tester, 'Cancelar');

    expect(app.location, AppRoutes.profile);
    expect(app.auth.currentUser, isNotNull);
  });

  testWidgets('erro ao carregar: BeeErrorState e Tentar novamente', (
    tester,
  ) async {
    final app = TestApp.signedIn();
    app.profiles.watchError = const NetworkException();
    await app.pump(tester, start: AppRoutes.profile);

    expect(app.location, AppRoutes.profile);
    expect(find.byType(BeeErrorState), findsOneWidget);
    expect(
      find.text('Sem conexão. Verifique sua internet e tente novamente.'),
      findsOneWidget,
    );

    app.profiles.watchError = null;
    await tapText(tester, 'Tentar novamente');
    expect(find.text('Luis Fernando'), findsOneWidget);
  });

  test('iniciais do nome', () {
    expect(initialsOf('Luis Fernando'), 'LF');
    expect(initialsOf('Luis Fernando Maia Santos'), 'LS');
    expect(initialsOf('  ana  '), 'A');
    expect(initialsOf(''), '?');
  });

  group('card Sua sequência (spec §4.6)', () {
    Future<void> openWithStreak(WidgetTester tester, int days) async {
      // testNow = 28/09/2026: uma refeição por dia, de hoje para trás.
      final app = TestApp.signedIn(
        meals: FakeMealRepository([
          for (var d = 0; d < days; d++)
            sampleMeal('m$d', DateTime(2026, 9, 28 - d, 12)),
        ]),
      );
      await app.pump(tester, start: AppRoutes.profile);
      await scrollTo(tester, find.text('Marcos de conquista'));
      await scrollTo(tester, find.text('100 dias'));
    }

    testWidgets('12 dias: 7 conquistado, 30 próximo, 100 Lenda', (
      tester,
    ) async {
      await openWithStreak(tester, 12);

      expect(find.text('Sua sequência'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('um dia de cada vez, continue assim!'), findsOneWidget);
      expect(find.text('7 dias'), findsOneWidget);
      expect(find.text('30 dias'), findsOneWidget);
      expect(find.text('Conquistado'), findsOneWidget);
      expect(find.text('Próximo'), findsOneWidget);
      expect(find.text('Lenda'), findsOneWidget);
    });

    testWidgets('0 dias: 7 é o próximo; 30 Consistente; 100 Lenda', (
      tester,
    ) async {
      await openWithStreak(tester, 0);

      expect(find.text('Conquistado'), findsNothing);
      expect(find.text('Próximo'), findsOneWidget);
      expect(find.text('Consistente'), findsOneWidget);
      expect(find.text('Lenda'), findsOneWidget);
      expect(
        find.text('Registre uma refeição ou um treino para começar.'),
        findsOneWidget,
      );
    });
  });
}
