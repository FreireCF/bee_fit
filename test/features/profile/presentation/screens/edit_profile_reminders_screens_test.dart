import 'package:bee_fit/app/router/app_routes.dart';
import 'package:bee_fit/features/profile/presentation/screens/reminders_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_notification_service.dart';
import '../../../../fakes/fake_profile_repository.dart';
import '../../../../helpers/finders.dart';
import '../../../../helpers/test_app.dart';

final _uid = FakeAuthRepository.defaultUser.uid;

TestApp _app({int? manual, bool reminder = false, bool grant = true}) =>
    TestApp(
      auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
      profiles: FakeProfileRepository({
        _uid: sampleProfile(manualCalorieGoal: manual)
            .copyWith(reminderEnabled: reminder),
      }),
      notifications: FakeNotificationService(grantPermission: grant),
    );

String _fieldText(WidgetTester tester, String label) =>
    tester.widget<EditableText>(fieldLabeled(label)).controller.text;

bool _switchValue(WidgetTester tester) =>
    tester.widget<Switch>(find.byType(Switch).first).value;

Future<void> _back(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
}

void main() {
  group('T21 Editar dados', () {
    testWidgets('vem preenchida com o perfil e a meta calculada', (
      tester,
    ) async {
      useSmallPhone(tester);
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);

      expect(find.text('Editar dados'), findsOneWidget);
      expect(_fieldText(tester, 'Nome completo'), 'Luis Fernando');
      expect(_fieldText(tester, 'Idade'), '28');
      expect(_fieldText(tester, 'Peso'), '69');
      expect(_fieldText(tester, 'Altura'), '174');
      await scrollTo(tester, find.text('Definir meta manualmente'));
      expect(
        find.text('Meta calculada pelos seus dados: 1.850 kcal'),
        findsOneWidget,
      );
      expect(_switchValue(tester), isFalse);
      expect(find.text('Meta diária'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('editar o peso recalcula a meta e volta ao Perfil', (
      tester,
    ) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);

      await fillField(tester, 'Peso', '80');
      await tapText(tester, 'Salvar alterações');

      expect(app.location, AppRoutes.profile);
      expect(find.text('Dados atualizados'), findsOneWidget);
      expect(app.profiles.profiles[_uid]!.calculatedCalorieGoal, 2220);
      expect(find.text('2.220'), findsOneWidget);
    });

    testWidgets('meta manual sobrescreve a calculada', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);

      await tapText(tester, 'Definir meta manualmente');
      await fillField(tester, 'Meta diária', '2000');
      await tapText(tester, 'Salvar alterações');

      expect(app.location, AppRoutes.profile);
      expect(app.profiles.profiles[_uid]!.manualCalorieGoal, 2000);
      expect(find.text('2.000'), findsOneWidget);
      expect(find.text('Definida manualmente'), findsOneWidget);
    });

    testWidgets('meta manual fora de 800–6000 não salva', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);

      await tapText(tester, 'Definir meta manualmente');
      await fillField(tester, 'Meta diária', '500');
      await tapText(tester, 'Salvar alterações');

      expect(app.location, AppRoutes.editProfile);
      expect(find.text('Entre 800 e 6.000 kcal.'), findsOneWidget);
      expect(app.profiles.profiles[_uid]!.manualCalorieGoal, isNull);
    });

    testWidgets('Voltar ao cálculo automático apaga a meta manual', (
      tester,
    ) async {
      final app = _app(manual: 2100);
      await app.pump(tester, start: AppRoutes.editProfile);
      await scrollTo(tester, find.text('Meta diária'));
      expect(_fieldText(tester, 'Meta diária'), '2100');

      await tapText(tester, 'Voltar ao cálculo automático');
      expect(find.text('Meta diária'), findsNothing);
      await tapText(tester, 'Salvar alterações');

      expect(app.profiles.profiles[_uid]!.manualCalorieGoal, isNull);
      // Salvar recalcula: 69 kg, 174 cm, 28 anos, moderado, emagrecer.
      expect(find.text('2.050'), findsOneWidget);
      expect(find.text('Definida manualmente'), findsNothing);
    });

    testWidgets('voltar sem alteração sai direto', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);
      await _back(tester);
      expect(app.location, AppRoutes.profile);
    });

    testWidgets('voltar com alteração pede confirmação', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);
      await fillField(tester, 'Idade', '30');

      await _back(tester);
      expect(find.text('Descartar alterações?'), findsOneWidget);
      await tapText(tester, 'Continuar editando');
      expect(app.location, AppRoutes.editProfile);

      // Desfazer a alteração libera a saída de novo.
      await fillField(tester, 'Idade', '28');
      await _back(tester);
      expect(app.location, AppRoutes.profile);
    });

    testWidgets('Descartar sai sem salvar', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.editProfile);
      await fillField(tester, 'Peso', '90');

      await _back(tester);
      await tapText(tester, 'Descartar');
      expect(app.location, AppRoutes.profile);
      expect(app.profiles.profiles[_uid]!.weightKg, 69);
    });
  });

  group('T22 Lembretes', () {
    testWidgets('ligar com permissão mostra o horário e agenda', (
      tester,
    ) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.reminders);

      expect(find.text('Lembretes'), findsOneWidget);
      expect(_switchValue(tester), isFalse);
      expect(find.text('Horário'), findsNothing);

      await tapText(tester, 'Lembrete diário');

      expect(app.notifications.permissionRequests, 1);
      expect(_switchValue(tester), isTrue);
      expect(find.text('Horário'), findsOneWidget);
      expect(find.text('18:00'), findsOneWidget);
      expect(app.notifications.scheduled, hasLength(7));
    });

    testWidgets('permissão negada explica e mantém desligado', (tester) async {
      final app = _app(grant: false);
      await app.pump(tester, start: AppRoutes.reminders);

      await tapText(tester, 'Lembrete diário');

      expect(
        find.text(RemindersScreen.permissionDeniedMessage),
        findsOneWidget,
      );
      expect(_switchValue(tester), isFalse);
      expect(app.profiles.profiles[_uid]!.reminderEnabled, isFalse);
      expect(app.notifications.scheduled, isEmpty);
    });

    testWidgets('desligar cancela os lembretes', (tester) async {
      final app = _app(reminder: true);
      await app.pump(tester, start: AppRoutes.reminders);
      expect(app.notifications.scheduled, isNotEmpty);

      await tapText(tester, 'Lembrete diário');

      expect(_switchValue(tester), isFalse);
      expect(app.notifications.scheduled, isEmpty);
      expect(app.notifications.permissionRequests, 0);
    });

    testWidgets('voltar leva ao Perfil', (tester) async {
      final app = _app();
      await app.pump(tester, start: AppRoutes.reminders);
      await _back(tester);
      expect(app.location, AppRoutes.profile);
    });
  });
}
