import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/user_profile.dart';
import '../providers/edit_profile_controller.dart';
import '../providers/profile_providers.dart';
import '../widgets/profile_form.dart';
import '../widgets/profile_form_controller.dart';
import '../widgets/setting_switch_tile.dart';

/// T21: Editar dados (spec §4.8). Formulário do passo 2 com o nome e a
/// seção "Meta calórica". Salvar recalcula a meta automática.
class EditProfileScreen extends ConsumerWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    return switch (profile) {
      AsyncValue(:final value?) => _EditProfileForm(profile: value),
      AsyncValue(:final error?) => Scaffold(
        body: SafeArea(
          child: BeeErrorState(
            message: errorMessageOf(error),
            onRetry: () => ref.invalidate(userProfileProvider),
          ),
        ),
      ),
      _ => const Scaffold(body: SafeArea(child: BeeLoading())),
    };
  }
}

class _EditProfileForm extends ConsumerStatefulWidget {
  const _EditProfileForm({required this.profile});

  final UserProfile profile;

  @override
  ConsumerState<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<_EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final ProfileFormController _form;
  late final TextEditingController _manualKcal;
  late bool _manual;
  late final Object _initial;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _form = ProfileFormController(
      initial: ProfileFormData(
        name: p.name,
        sex: p.sex,
        age: p.age,
        weightKg: p.weightKg,
        heightCm: p.heightCm,
        activityLevel: p.activityLevel,
        goal: p.goal,
      ),
    );
    _manual = p.hasManualCalorieGoal;
    _manualKcal = TextEditingController(
      text: p.manualCalorieGoal?.toString() ?? '',
    );
    _initial = _snapshot();
    for (final listenable in [
      _form,
      _form.name,
      _form.age,
      _form.weight,
      _form.height,
      _manualKcal,
    ]) {
      listenable.addListener(_updateDirty);
    }
  }

  @override
  void dispose() {
    _form.dispose();
    _manualKcal.dispose();
    super.dispose();
  }

  /// Tudo o que o usuário pode alterar, para saber se houve mudança.
  Object _snapshot() => (
    _form.name.text.trim(),
    _form.age.text.trim(),
    _form.weight.text.trim(),
    _form.height.text.trim(),
    _form.sex,
    _form.activityLevel,
    _form.goal,
    _manual,
    _manual ? _manualKcal.text.trim() : '',
  );

  void _updateDirty() {
    final dirty = _snapshot() != _initial;
    if (dirty != _dirty) setState(() => _dirty = dirty);
  }

  void _setManual(bool on) {
    setState(() => _manual = on);
    _updateDirty();
  }

  /// `pop` direto não consulta o `PopScope`.
  void _leave() => context.pop();

  Future<void> _confirmDiscard() async {
    final discard = await showBeeDiscardDialog(
      context,
      title: 'Descartar alterações?',
    );
    if (discard && mounted) _leave();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref
        .read(editProfileControllerProvider.notifier)
        .save(
          _form.toData(),
          manualCalorieGoal: _manual
              ? int.parse(_manualKcal.text.trim())
              : null,
        );
    if (!ok || !mounted) return;
    showBeeSnackBar(
      context,
      'Dados atualizados',
      type: BeeSnackBarType.success,
    );
    _leave();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(editProfileControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final saving = ref.watch(editProfileControllerProvider).isLoading;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.lg,
                    AppSpacing.screenPadding,
                    0,
                  ),
                  child: BeeHeader(
                    title: 'Editar dados',
                    onBack: () => Navigator.of(context).maybePop(),
                  ),
                ),
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(AppSpacing.screenPadding),
                      children: [
                        ProfileForm(controller: _form, showName: true),
                        const SizedBox(height: AppSpacing.xxxl),
                        const BeeSectionHeader(title: 'Meta calórica'),
                        const SizedBox(height: AppSpacing.sm),
                        _CalorieGoalSection(
                          calculatedKcal: widget.profile.calculatedCalorieGoal,
                          manual: _manual,
                          controller: _manualKcal,
                          onManualChanged: _setManual,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.sm,
                    AppSpacing.screenPadding,
                    AppSpacing.xl,
                  ),
                  child: BeeButton(
                    label: 'Salvar alterações',
                    loading: saving,
                    onPressed: _save,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Interruptor "Definir meta manualmente", campo de kcal e "Voltar ao
/// cálculo automático".
class _CalorieGoalSection extends StatelessWidget {
  const _CalorieGoalSection({
    required this.calculatedKcal,
    required this.manual,
    required this.controller,
    required this.onManualChanged,
  });

  final int calculatedKcal;
  final bool manual;
  final TextEditingController controller;
  final ValueChanged<bool> onManualChanged;

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingSwitchTile(
            title: 'Definir meta manualmente',
            subtitle:
                'Meta calculada pelos seus dados: '
                '${Formatters.kcal(calculatedKcal)}',
            value: manual,
            onChanged: onManualChanged,
          ),
          if (manual) ...[
            const SizedBox(height: AppSpacing.xl),
            BeeTextField(
              label: 'Meta diária',
              controller: controller,
              suffixText: 'kcal',
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
              ],
              validator: Validators.manualCalorieGoal,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: AppSpacing.sm),
            BeeButton(
              label: 'Voltar ao cálculo automático',
              icon: Icons.refresh_rounded,
              variant: BeeButtonVariant.text,
              onPressed: () => onManualChanged(false),
            ),
          ],
        ],
      ),
    );
  }
}
