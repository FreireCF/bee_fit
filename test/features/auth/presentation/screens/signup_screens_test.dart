import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/core/design_system/widgets/bee_step_indicator.dart';
import 'package:bee_fit/features/auth/presentation/screens/signup_step1_screen.dart';
import 'package:bee_fit/features/auth/presentation/screens/signup_step2_screen.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

Future<void> _fillStep1(WidgetTester tester, {String? email}) async {
  await fillField(tester, 'Nome completo', 'Luis Fernando');
  await fillField(tester, 'E-mail', email ?? 'luis@email.com');
  await fillField(tester, 'Senha', '12345678');
  await fillField(tester, 'Confirmar senha', '12345678');
}

Future<void> _fillStep2(WidgetTester tester) async {
  await fillField(tester, 'Idade', '28');
  await fillField(tester, 'Peso', '72,5');
  await fillField(tester, 'Altura', '175');
  await tapText(tester, 'Masculino');
  await tapText(tester, 'Sedentário');
  await tapText(tester, 'Manter massa corporal');
}

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

void main() {
  late TestApp app;

  setUp(() => app = TestApp());

  group('passo 1', () {
    testWidgets('mostra o passo 1 de 2 com os campos do Figma', (tester) async {
      useSmallPhone(tester);
      await app.pump(tester, start: AppRoutes.signup);

      expect(find.byType(SignupStep1Screen), findsOneWidget);
      expect(find.text('Passo 1 de 2'), findsOneWidget);
      expect(find.text('Vamos começar'), findsOneWidget);
      expect(
        tester.widget<BeeStepIndicator>(find.byType(BeeStepIndicator)).current,
        1,
      );
      for (final label in [
        'Nome completo',
        'E-mail',
        'Senha',
        'Confirmar senha',
      ]) {
        expect(fieldLabeled(label), findsOneWidget, reason: label);
      }
    });

    testWidgets('valida localmente antes de continuar', (tester) async {
      await app.pump(tester, start: AppRoutes.signup);
      await fillField(tester, 'Senha', '12345678');
      await fillField(tester, 'Confirmar senha', '1234567X');
      await tapText(tester, 'Continuar');

      expect(find.text('Informe seu nome completo.'), findsOneWidget);
      expect(find.text('Informe seu e-mail.'), findsOneWidget);
      expect(find.text('As senhas não coincidem.'), findsOneWidget);
      expect(app.location, AppRoutes.signup);
      expect(app.auth.createAccountCalls, 0);
    });

    testWidgets('sem nada preenchido, voltar não pede confirmação', (
      tester,
    ) async {
      await app.pump(tester, start: AppRoutes.login);
      await tapText(tester, 'Criar conta');
      await _back(tester);

      expect(find.text('Descartar cadastro?'), findsNothing);
      expect(app.location, AppRoutes.login);
    });

    testWidgets('com campo preenchido, voltar pede "Descartar cadastro?"', (
      tester,
    ) async {
      await app.pump(tester, start: AppRoutes.login);
      await tapText(tester, 'Criar conta');
      await fillField(tester, 'Nome completo', 'Luis');

      await _back(tester);
      expect(find.text('Descartar cadastro?'), findsOneWidget);
      await tapText(tester, 'Continuar editando');
      expect(app.location, AppRoutes.signup);
      expect(find.text('Luis'), findsOneWidget);

      // A seta do cabeçalho segue a mesma regra.
      await tester.tap(find.bySemanticsLabel('Voltar'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Descartar');
      expect(app.location, AppRoutes.login);
    });
  });

  group('passo 2', () {
    testWidgets('mostra o passo 2 sem estourar em 360×640', (tester) async {
      useSmallPhone(tester);
      await app.pump(tester, start: AppRoutes.signup);
      await _fillStep1(tester);
      await tapText(tester, 'Continuar');

      expect(find.byType(SignupStep2Screen), findsOneWidget);
      expect(find.text('Passo 2 de 2'), findsOneWidget);
      expect(find.text('Conte um pouco sobre você'), findsOneWidget);
      expect(fieldLabeled('Nome completo'), findsNothing);
      for (final level in ['Sedentário', 'Leve', 'Moderado', 'Alto']) {
        expect(find.text(level), findsOneWidget);
      }
      expect(find.text('Manter massa corporal'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('valida medidas e escolhas obrigatórias', (tester) async {
      await app.pump(tester, start: AppRoutes.signup);
      await _fillStep1(tester);
      await tapText(tester, 'Continuar');

      await fillField(tester, 'Idade', '13');
      await fillField(tester, 'Peso', '25');
      await fillField(tester, 'Altura', '250');
      await tapText(tester, 'Criar conta');

      expect(find.text('Entre 14 e 100 anos.'), findsOneWidget);
      expect(find.text('Entre 30 e 300 kg.'), findsOneWidget);
      expect(find.text('Entre 120 e 230 cm.'), findsOneWidget);
      expect(find.text('Selecione o sexo.'), findsOneWidget);
      expect(find.text('Selecione o nível de atividade.'), findsOneWidget);
      expect(find.text('Selecione o objetivo.'), findsOneWidget);
      expect(app.auth.createAccountCalls, 0);
    });

    testWidgets('criar conta grava o perfil com a meta e abre a Home', (
      tester,
    ) async {
      await app.pump(tester, start: AppRoutes.login);
      await tapText(tester, 'Criar conta');
      await _fillStep1(tester);
      await tapText(tester, 'Continuar');
      await _fillStep2(tester);
      await tapText(tester, 'Criar conta');

      expect(app.location, AppRoutes.home);
      expect(app.router.canPop(), isFalse);
      final profile = app.profiles.profiles['uid-luis@email.com']!;
      expect(profile.name, 'Luis Fernando');
      expect(profile.sex, Sex.male);
      expect(profile.weightKg, 72.5);
      expect(profile.goal, Goal.maintain);
      expect(profile.calculatedCalorieGoal, 2020);
      expect(profile.createdAt, testNow);
    });

    testWidgets('voltar ao passo 1 preserva os dados', (tester) async {
      await app.pump(tester, start: AppRoutes.signup);
      await _fillStep1(tester);
      await tapText(tester, 'Continuar');

      await _back(tester);
      expect(app.location, AppRoutes.signup);
      expect(find.text('Luis Fernando'), findsOneWidget);
      expect(find.text('luis@email.com'), findsOneWidget);
    });

    testWidgets('e-mail em uso volta ao passo 1 com o erro no campo', (
      tester,
    ) async {
      app.auth.accounts['luis@email.com'] = 'outra-senha';
      await app.pump(tester, start: AppRoutes.signup);
      await _fillStep1(tester);
      await tapText(tester, 'Continuar');
      await _fillStep2(tester);
      await tapText(tester, 'Criar conta');

      expect(app.location, AppRoutes.signup);
      expect(find.text('Este e-mail já está em uso.'), findsOneWidget);
      expect(find.text('Luis Fernando'), findsOneWidget);
      expect(app.profiles.profiles, isEmpty);

      // Ao corrigir o e-mail, o erro some.
      await fillField(tester, 'E-mail', 'luis2@email.com');
      await tester.pump();
      expect(find.text('Este e-mail já está em uso.'), findsNothing);
    });
  });

  testWidgets('modo só-perfil: logado sem perfil grava só o perfil', (
    tester,
  ) async {
    await app.auth.createAccount(
      name: 'Luis Fernando',
      email: 'luis@email.com',
      password: '12345678',
    );
    await app.pump(tester);
    expect(app.location, AppRoutes.signupData);
    expect(find.byType(BeeStepIndicator), findsNothing);

    final name = tester.widget<EditableText>(fieldLabeled('Nome completo'));
    expect(name.controller.text, 'Luis Fernando');

    await _fillStep2(tester);
    await tapText(tester, 'Concluir cadastro');

    expect(app.location, AppRoutes.home);
    expect(app.auth.createAccountCalls, 1, reason: 'só a do arrange');
    expect(app.profiles.profiles['uid-luis@email.com']!.name, 'Luis Fernando');
  });
}
