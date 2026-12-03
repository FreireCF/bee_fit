import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/reminder_planner.dart';
import '../../domain/user_profile.dart';
import '../providers/profile_providers.dart';
import '../providers/reminder_providers.dart';
import '../widgets/setting_switch_tile.dart';

/// T22: Lembretes (spec §4.8, §4.9). As alterações são salvas na hora.
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  static const String permissionDeniedMessage =
      'Sem permissão para notificações. Ative as notificações do BeeFit nas '
      'configurações do aparelho para receber o lembrete.';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(reminderSettingsControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.lg,
                AppSpacing.screenPadding,
                0,
              ),
              child: BeeHeader(title: 'Lembretes'),
            ),
            Expanded(
              child: switch (profile) {
                AsyncValue(:final value?) => _Content(profile: value),
                AsyncValue(:final error?) => BeeErrorState(
                  message: errorMessageOf(error),
                  onRetry: () => ref.invalidate(userProfileProvider),
                ),
                _ => const BeeLoading(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.profile});

  final UserProfile profile;

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool on) async {
    final result = await ref
        .read(reminderSettingsControllerProvider.notifier)
        .setEnabled(on);
    if (!context.mounted) return;
    if (result == ReminderToggleResult.permissionDenied) {
      showBeeSnackBar(
        context,
        RemindersScreen.permissionDeniedMessage,
        type: BeeSnackBarType.error,
      );
    }
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    (int, int) current,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.$1, minute: current.$2),
    );
    if (picked == null) return;
    await ref
        .read(reminderSettingsControllerProvider.notifier)
        .setTime(picked.hour, picked.minute);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saving = ref.watch(reminderSettingsControllerProvider).isLoading;
    final time =
        ReminderPlanner.parseTime(profile.reminderTime) ??
        ReminderPlanner.parseTime(UserProfile.defaultReminderTime)!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        BeeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SettingSwitchTile(
                title: 'Lembrete diário',
                subtitle:
                    'Avisamos só nos dias em que você ainda não registrou '
                    'nenhuma refeição ou treino.',
                value: profile.reminderEnabled,
                onChanged: saving ? null : (on) => _toggle(context, ref, on),
              ),
              if (profile.reminderEnabled) ...[
                const SizedBox(height: AppSpacing.xl),
                BeePickerField(
                  label: 'Horário',
                  value: ReminderPlanner.formatTime(time.$1, time.$2),
                  icon: Icons.schedule_rounded,
                  onTap: () {
                    if (!saving) _pickTime(context, ref, time);
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
