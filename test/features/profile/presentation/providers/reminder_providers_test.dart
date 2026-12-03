import 'package:bee_fit/features/auth/presentation/providers/auth_providers.dart';
import 'package:bee_fit/features/profile/domain/reminder_planner.dart';
import 'package:bee_fit/features/profile/presentation/providers/edit_profile_controller.dart';
import 'package:bee_fit/features/profile/presentation/providers/reminder_providers.dart';
import 'package:bee_fit/features/profile/presentation/widgets/profile_form_controller.dart';
import 'package:bee_fit/features/profile/domain/profile_enums.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_meal_repositories.dart';
import '../../../../fakes/fake_notification_service.dart';
import '../../../../fakes/fake_profile_repository.dart';
import '../../../../helpers/test_app.dart';

final _uid = FakeAuthRepository.defaultUser.uid;

/// Container com os fakes do [TestApp] (testNow = 28/09/2026 10:00).
ProviderContainer _container(TestApp app) {
  final container = ProviderContainer(
    overrides: app.overrides(),
    retry: (_, _) => null,
  );
  addTearDown(container.dispose);
  // Os controllers são autoDispose: como numa tela, alguém os observa.
  container
    ..listen(reminderSettingsControllerProvider, (_, _) {})
    ..listen(editProfileControllerProvider, (_, _) {});
  return container;
}

TestApp _app({
  bool reminderEnabled = false,
  String reminderTime = '18:00',
  int? manualCalorieGoal,
  FakeMealRepository? meals,
  bool grant = true,
}) => TestApp(
  auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
  profiles: FakeProfileRepository({
    FakeAuthRepository.defaultUser.uid: sampleProfile(
      manualCalorieGoal: manualCalorieGoal,
    ).copyWith(reminderEnabled: reminderEnabled, reminderTime: reminderTime),
  }),
  meals: meals,
  notifications: FakeNotificationService(grantPermission: grant),
);

/// Mantém o sync vivo e espera ele terminar.
Future<void> _sync(ProviderContainer c) async {
  c.listen(reminderSyncProvider, (_, _) {});
  await c.read(reminderSyncProvider.future);
  await c.pump();
  await c.read(reminderSyncProvider.future);
}

void main() {
  group('reminderSync (spec §4.9)', () {
    test('desligado: cancela tudo e não agenda', () async {
      final app = _app();
      await _sync(_container(app));
      expect(app.notifications.scheduled, isEmpty);
      expect(app.notifications.cancelCalls, greaterThan(0));
    });

    test(
      'ligado, sem registro hoje: 7 dias a partir de hoje às 18:00',
      () async {
        final app = _app(reminderEnabled: true);
        await _sync(_container(app));
        final at = app.notifications.scheduled.map((n) => n.at).toList();
        expect(at, hasLength(7));
        expect(at.first, DateTime(2026, 9, 28, 18));
      },
    );

    test('registrar uma refeição hoje reagenda e pula hoje', () async {
      final app = _app(reminderEnabled: true);
      final c = _container(app);
      await _sync(c);
      expect(app.notifications.scheduled, hasLength(7));

      await app.meals.addMeal(_uid, sampleMeal('', DateTime(2026, 9, 28, 9)));
      await _sync(c);

      expect(app.notifications.scheduled, hasLength(6));
      expect(app.notifications.scheduled.first.at, DateTime(2026, 9, 29, 18));
      expect(
        app.notifications.scheduled.first.body,
        '${ReminderPlanner.baseBody} Você está em 1 dia.',
      );
    });

    test('mudar o horário reagenda', () async {
      final app = _app(reminderEnabled: true);
      final c = _container(app);
      await _sync(c);

      await c.read(reminderSettingsControllerProvider.notifier).setTime(7, 30);
      await _sync(c);

      // 07:30 de hoje já passou (agora são 10:00): começa amanhã.
      expect(app.notifications.scheduled, hasLength(6));
      expect(
        app.notifications.scheduled.first.at,
        DateTime(2026, 9, 29, 7, 30),
      );
      expect(app.profiles.profiles[_uid]!.reminderTime, '07:30');
    });

    test('sair da conta cancela os lembretes', () async {
      final app = _app(reminderEnabled: true);
      final c = _container(app);
      await _sync(c);
      expect(app.notifications.scheduled, isNotEmpty);

      await c.read(signOutControllerProvider.notifier).signOut();
      expect(app.notifications.scheduled, isEmpty);
      expect(app.auth.currentUser, isNull);
    });
  });

  group('ReminderSettingsController (T22)', () {
    test('ligar com permissão salva e agenda', () async {
      final app = _app();
      final c = _container(app);
      await _sync(c);

      final result = await c
          .read(reminderSettingsControllerProvider.notifier)
          .setEnabled(true);
      await _sync(c);

      expect(result, ReminderToggleResult.enabled);
      expect(app.notifications.permissionRequests, 1);
      expect(app.profiles.profiles[_uid]!.reminderEnabled, isTrue);
      expect(app.notifications.scheduled, hasLength(7));
    });

    test('permissão negada: não liga e não agenda', () async {
      final app = _app(grant: false);
      final c = _container(app);
      await _sync(c);

      final result = await c
          .read(reminderSettingsControllerProvider.notifier)
          .setEnabled(true);

      expect(result, ReminderToggleResult.permissionDenied);
      expect(app.profiles.profiles[_uid]!.reminderEnabled, isFalse);
      expect(app.notifications.scheduled, isEmpty);
      expect(c.read(reminderSettingsControllerProvider).hasError, isFalse);
    });

    test('desligar não pede permissão e cancela', () async {
      final app = _app(reminderEnabled: true);
      final c = _container(app);
      await _sync(c);

      await c
          .read(reminderSettingsControllerProvider.notifier)
          .setEnabled(false);
      await _sync(c);

      expect(app.notifications.permissionRequests, 0);
      expect(app.profiles.profiles[_uid]!.reminderEnabled, isFalse);
      expect(app.notifications.scheduled, isEmpty);
    });
  });

  group('EditProfileController (T21)', () {
    ProfileFormData data({double weightKg = 69, String name = 'Luis'}) =>
        ProfileFormData(
          name: name,
          sex: Sex.male,
          age: 28,
          weightKg: weightKg,
          heightCm: 174,
          activityLevel: ActivityLevel.moderate,
          goal: Goal.loseWeight,
        );

    test('editar o peso recalcula a meta automática', () async {
      final app = _app();
      final c = _container(app);
      await _sync(c); // carrega a sessão e o perfil
      final ok = await c
          .read(editProfileControllerProvider.notifier)
          .save(data(weightKg: 80, name: 'Luis F.'));

      expect(ok, isTrue);
      final saved = app.profiles.profiles[_uid]!;
      // TMB = 10×80 + 6,25×174 − 5×28 + 5 = 1752,5; ×1,55 − 500 → 2216,4.
      expect(saved.calculatedCalorieGoal, 2220);
      expect(saved.effectiveCalorieGoal, 2220);
      expect(saved.weightKg, 80);
      expect(saved.name, 'Luis F.');
      expect(saved.updatedAt, testNow);
    });

    test(
      'meta manual sobrescreve, mas a calculada continua atualizada',
      () async {
        final app = _app();
        final c = _container(app);
        await _sync(c); // carrega a sessão e o perfil
        await c
            .read(editProfileControllerProvider.notifier)
            .save(data(weightKg: 80), manualCalorieGoal: 2000);

        final saved = app.profiles.profiles[_uid]!;
        expect(saved.manualCalorieGoal, 2000);
        expect(saved.calculatedCalorieGoal, 2220);
        expect(saved.effectiveCalorieGoal, 2000);
      },
    );

    test('voltar ao cálculo automático apaga a manual', () async {
      final app = _app(manualCalorieGoal: 2100);
      final c = _container(app);
      await _sync(c); // carrega a sessão e o perfil
      await c.read(editProfileControllerProvider.notifier).save(data());

      final saved = app.profiles.profiles[_uid]!;
      expect(saved.manualCalorieGoal, isNull);
      expect(saved.effectiveCalorieGoal, saved.calculatedCalorieGoal);
    });

    test('meta manual fora de 800–6000: erro, nada salvo', () async {
      final app = _app();
      final c = _container(app);
      await _sync(c); // carrega a sessão e o perfil
      final ok = await c
          .read(editProfileControllerProvider.notifier)
          .save(data(), manualCalorieGoal: 500);

      expect(ok, isFalse);
      expect(c.read(editProfileControllerProvider).hasError, isTrue);
      expect(app.profiles.profiles[_uid]!.manualCalorieGoal, isNull);
    });
  });
}
