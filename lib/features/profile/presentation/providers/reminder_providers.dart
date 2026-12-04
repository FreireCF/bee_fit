import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/services/notification_service.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../streak/presentation/providers/streak_providers.dart';
import '../../domain/reminder_planner.dart';
import '../../domain/user_profile.dart';
import 'profile_providers.dart';

part 'reminder_providers.g.dart';

@Riverpod(keepAlive: true)
ReminderPlanner reminderPlanner(Ref ref) => const ReminderPlanner();

@Riverpod(keepAlive: true)
Future<void> reminderSync(Ref ref) async {
  final settings = await ref.watch(
    userProfileProvider.selectAsync(
      (p) => p == null ? null : (p.reminderEnabled, p.reminderTime),
    ),
  );
  final service = ref.watch(notificationServiceProvider);
  try {
    if (settings == null || !settings.$1) {
      await service.cancelAll();
      return;
    }
    final status = await ref.watch(streakStatusProvider.future);
    final slots = ref
        .watch(reminderPlannerProvider)
        .plan(
          now: ref.read(clockProvider)(),
          time: settings.$2,
          streak: status.days,
          todayDone: status.todayDone,
        );
    await service.replaceAll([
      for (final s in slots)
        LocalNotification(id: s.id, at: s.at, title: s.title, body: s.body),
    ]);
  } catch (e) {
    debugPrint('Falha ao agendar o lembrete: $e');
  }
}

enum ReminderToggleResult { enabled, disabled, permissionDenied, failure }

@riverpod
class ReminderSettingsController extends _$ReminderSettingsController {
  @override
  FutureOr<void> build() {}

  Future<ReminderToggleResult> setEnabled(bool enabled) async {
    if (enabled) {
      state = const AsyncLoading();
      final bool granted;
      try {
        granted = await ref
            .read(notificationServiceProvider)
            .requestPermission();
      } catch (e, st) {
        state = AsyncError(e, st);
        return ReminderToggleResult.failure;
      }
      if (!granted) {
        state = const AsyncData(null);
        return ReminderToggleResult.permissionDenied;
      }
    }
    final ok = await _save((p) => p.copyWith(reminderEnabled: enabled));
    if (!ok) return ReminderToggleResult.failure;
    return enabled
        ? ReminderToggleResult.enabled
        : ReminderToggleResult.disabled;
  }

  Future<bool> setTime(int hour, int minute) => _save(
    (p) => p.copyWith(reminderTime: ReminderPlanner.formatTime(hour, minute)),
  );

  Future<bool> _save(UserProfile Function(UserProfile) change) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final uid = ref.read(authStateProvider).value?.uid;
      if (uid == null) throw const PermissionException();
      final profile = await ref.read(userProfileProvider.future);
      if (profile == null) throw const NotFoundException();
      final updated = change(profile)
          .copyWith(updatedAt: ref.read(clockProvider)());
      await ref.read(profileRepositoryProvider).saveProfile(uid, updated);
    });
    if (ref.mounted) state = result;
    return !result.hasError;
  }
}
