import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  Future<void> open(WidgetTester tester) async {
    await app.pump(tester, start: AppRoutes.login);
    await tapText(tester, 'Esqueci minha senha');
  }

  testWidgets('envia o link e mostra a mensagem neutra', (tester) async {
    await open(tester);
    await fillField(tester, 'E-mail', 'luis@email.com');
    await tapText(tester, 'Enviar link');

    expect(find.text(kPasswordResetSentMessage), findsOneWidget);
    expect(app.auth.passwordResetEmails, ['luis@email.com']);

    await tapText(tester, 'Voltar ao login');
    expect(app.location, AppRoutes.login);
  });

  testWidgets('e-mail sem conta mostra a mesma mensagem', (tester) async {
    await open(tester);
    app.auth.nextError = AuthException.fromCode(
      AuthErrorCode.invalidCredentials,
    );
    await fillField(tester, 'E-mail', 'ninguem@email.com');
    await tapText(tester, 'Enviar link');

    expect(find.text(kPasswordResetSentMessage), findsOneWidget);
  });

  testWidgets('valida o e-mail e mostra erro de rede', (tester) async {
    await open(tester);
    await tapText(tester, 'Enviar link');
    expect(find.text('Informe seu e-mail.'), findsOneWidget);

    app.auth.nextError = const NetworkException();
    await fillField(tester, 'E-mail', 'luis@email.com');
    await tapText(tester, 'Enviar link');
    expect(
      find.text('Sem conexão. Verifique sua internet e tente novamente.'),
      findsOneWidget,
    );
    expect(find.text(kPasswordResetSentMessage), findsNothing);
  });

  testWidgets('voltar leva ao Login', (tester) async {
    await open(tester);
    await tester.tap(find.bySemanticsLabel('Voltar'));
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.login);
  });
}
