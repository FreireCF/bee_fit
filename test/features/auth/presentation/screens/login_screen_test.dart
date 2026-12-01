import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_profile_repository.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

void main() {
  late TestApp app;

  setUp(() {
    app = TestApp();
    app.auth.accounts['luis@email.com'] = '12345678';
    app.profiles.profiles['uid-luis@email.com'] = sampleProfile();
  });

  testWidgets('mostra os elementos do Figma', (tester) async {
    useSmallPhone(tester);
    await app.pump(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(
      find.text('Entre para acompanhar seu treino e sua alimentação'),
      findsOneWidget,
    );
    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
    expect(find.text('Esqueci minha senha'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('Ainda não tem conta?'), findsOneWidget);
    expect(find.text('Criar conta'), findsOneWidget);
  });

  testWidgets('campos vazios mostram os erros de validação', (tester) async {
    await app.pump(tester);
    await tapText(tester, 'Entrar');

    expect(find.text('Informe seu e-mail.'), findsOneWidget);
    expect(find.text('Informe sua senha.'), findsOneWidget);
    expect(app.location, AppRoutes.login);
  });

  testWidgets('senha com menos de 8 caracteres é bloqueada', (tester) async {
    await app.pump(tester);
    await fillField(tester, 'E-mail', 'luis@email.com');
    await fillField(tester, 'Senha', '1234567');
    await tapText(tester, 'Entrar');

    expect(
      find.text('A senha deve ter pelo menos 8 caracteres.'),
      findsOneWidget,
    );
    expect(app.location, AppRoutes.login);
  });

  testWidgets('credenciais certas abrem a Home', (tester) async {
    await app.pump(tester);
    await fillField(tester, 'E-mail', 'luis@email.com');
    await fillField(tester, 'Senha', '12345678');
    await tapText(tester, 'Entrar');

    expect(app.location, AppRoutes.home);
  });

  testWidgets('senha errada: erro do Firebase em pt-BR', (tester) async {
    await app.pump(tester);
    await fillField(tester, 'E-mail', 'luis@email.com');
    await fillField(tester, 'Senha', 'senha-errada');
    await tapText(tester, 'Entrar');

    expect(find.text('E-mail ou senha incorretos.'), findsOneWidget);
    expect(app.location, AppRoutes.login);
  });

  testWidgets('sem conexão e muitas tentativas em pt-BR', (tester) async {
    await app.pump(tester);
    await fillField(tester, 'E-mail', 'luis@email.com');
    await fillField(tester, 'Senha', '12345678');

    app.auth.nextError = const NetworkException();
    await tapText(tester, 'Entrar');
    expect(
      find.text('Sem conexão. Verifique sua internet e tente novamente.'),
      findsOneWidget,
    );

    app.auth.nextError = AuthException.fromCode(AuthErrorCode.tooManyRequests);
    await tapText(tester, 'Entrar');
    expect(
      find.text('Muitas tentativas. Aguarde alguns minutos e tente novamente.'),
      findsOneWidget,
    );
  });

  testWidgets('links: Esqueci minha senha e Criar conta', (tester) async {
    await app.pump(tester);

    await tapText(tester, 'Esqueci minha senha');
    expect(app.location, AppRoutes.forgotPassword);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.login);

    await tapText(tester, 'Criar conta');
    expect(app.location, AppRoutes.signup);
  });
}
