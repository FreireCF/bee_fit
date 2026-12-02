import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/utils/formatters.dart';
import '../../../profile/domain/user_profile.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../domain/cardio_calorie_calculator.dart';
import '../../domain/catalog.dart';
import '../providers/cardio_form_controller.dart';
import '../providers/workout_providers.dart';
import '../widgets/kcal_estimate_card.dart';
import '../widgets/picker_field.dart';

/// T17: registrar cardio (spec §4.4). Salvar volta para a T12; sair com
/// algum campo preenchido pede confirmação (spec §6).
class CardioFormScreen extends ConsumerWidget {
  const CardioFormScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogProvider);
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: switch ((catalog, profile)) {
          (AsyncValue(:final error?), _) ||
          (_, AsyncValue(:final error?)) => Column(
            children: [
              const _Header(),
              Expanded(
                child: BeeErrorState(
                  message: errorMessageOf(error),
                  onRetry: () {
                    ref.invalidate(catalogProvider);
                    ref.invalidate(userProfileProvider);
                  },
                ),
              ),
            ],
          ),
          (AsyncValue(value: final c?), AsyncValue(value: final p?)) =>
            _CardioForm(catalog: c, profile: p),
          (AsyncData(), AsyncData(value: null)) => const Column(
            children: [
              _Header(),
              Expanded(
                child: BeeEmptyState(
                  icon: Icons.person_off_outlined,
                  title: 'Complete seu perfil para registrar cardio',
                ),
              ),
            ],
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.lg,
        AppSpacing.screenPadding,
        0,
      ),
      child: BeeHeader(
        title: 'Registrar cardio',
        subtitle: 'Corrida, bicicleta, caminhada…',
        onBack: onBack,
      ),
    );
  }
}

class _CardioForm extends ConsumerStatefulWidget {
  const _CardioForm({required this.catalog, required this.profile});

  final Catalog catalog;
  final UserProfile profile;

  @override
  ConsumerState<_CardioForm> createState() => _CardioFormState();
}

class _CardioFormState extends ConsumerState<_CardioForm> {
  static final RegExp _distancePattern = RegExp(r'^\d{0,3}([,.]\d{0,2})?$');

  /// Até 3 dígitos e duas casas decimais ("5,25").
  static final TextInputFormatter _distanceFormatter =
      TextInputFormatter.withFunction(
        (oldValue, newValue) =>
            _distancePattern.hasMatch(newValue.text) ? newValue : oldValue,
      );

  final _formKey = GlobalKey<FormState>();
  final _duration = TextEditingController();
  final _distance = TextEditingController();
  String? _modalityId;
  late DateTime _dateTime;
  late final DateTime _initialDateTime;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    _initialDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    );
    _dateTime = _initialDateTime;
    _duration.addListener(_refresh);
    _distance.addListener(_refresh);
  }

  @override
  void dispose() {
    _duration.dispose();
    _distance.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  bool get _hasInput =>
      _modalityId != null ||
      _duration.text.isNotEmpty ||
      _distance.text.isNotEmpty ||
      _dateTime != _initialDateTime;

  int? get _durationMin => int.tryParse(_duration.text);

  double? get _distanceKm {
    final v = _distance.text.trim();
    if (v.isEmpty) return null;
    return double.tryParse(v.replaceAll(',', '.'));
  }

  int? get _kcal {
    final minutes = _durationMin;
    final modality = widget.catalog.cardio
        .where((m) => m.id == _modalityId)
        .firstOrNull;
    if (modality == null ||
        minutes == null ||
        !CardioCalorieCalculator.isValidDuration(minutes)) {
      return null;
    }
    return ref
        .read(cardioCalorieCalculatorProvider)
        .estimate(
          met: modality.met,
          weightKg: widget.profile.weightKg,
          durationMin: minutes,
        );
  }

  String? _validateDuration(String? value) {
    final v = int.tryParse((value ?? '').trim());
    if (v == null || !CardioCalorieCalculator.isValidDuration(v)) {
      return 'Entre ${CardioCalorieCalculator.minDurationMin} e '
          '${CardioCalorieCalculator.maxDurationMin} minutos.';
    }
    return null;
  }

  String? _validateDistance(String? value) {
    if ((value ?? '').trim().isEmpty) return null;
    final v = _distanceKm;
    if (v == null || v <= 0) return 'Informe uma distância maior que zero.';
    return null;
  }

  Future<void> _pickDate() async {
    final now = ref.read(clockProvider)();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateTime,
      firstDate: DateTime(now.year - 1, now.month, now.day),
      lastDate: now,
    );
    if (picked == null) return;
    setState(() {
      _dateTime = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _dateTime.hour,
        _dateTime.minute,
      );
      _dateError = null;
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dateTime),
    );
    if (picked == null) return;
    setState(() {
      _dateTime = DateTime(
        _dateTime.year,
        _dateTime.month,
        _dateTime.day,
        picked.hour,
        picked.minute,
      );
      _dateError = null;
    });
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final future = _dateTime.isAfter(ref.read(clockProvider)());
    setState(
      () => _dateError = future ? CardioFormController.futureDateMessage : null,
    );
    if (!_formKey.currentState!.validate() || future) return;
    final saved = await ref
        .read(cardioFormControllerProvider.notifier)
        .save(
          modalityId: _modalityId!,
          durationMin: _durationMin!,
          distanceKm: _distanceKm,
          dateTime: _dateTime,
        );
    if (!mounted || saved == null) return;
    showBeeSnackBar(
      context,
      'Cardio registrado',
      type: BeeSnackBarType.success,
    );
    _leave();
  }

  /// `pop` direto não consulta o `PopScope`.
  void _leave() => context.pop();

  Future<void> _confirmDiscard() async {
    final discard = await showBeeDiscardDialog(
      context,
      title: 'Descartar cardio?',
    );
    if (discard && mounted) _leave();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(cardioFormControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final saving = ref.watch(cardioFormControllerProvider).isLoading;

    return PopScope(
      canPop: !_hasInput,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: Column(
        children: [
          _Header(onBack: () => Navigator.of(context).maybePop()),
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                children: [
                  BeeChoiceField<String>(
                    label: 'Modalidade',
                    value: _modalityId,
                    requiredMessage: 'Selecione a modalidade.',
                    onChanged: (id) => setState(() => _modalityId = id),
                    selector: (value, onSelect) => Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final m in widget.catalog.cardio)
                          BeeChip(
                            label: m.name,
                            selected: m.id == value,
                            onTap: () => onSelect(m.id),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: BeeTextField(
                          label: 'Duração',
                          controller: _duration,
                          suffixText: 'min',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                          validator: _validateDuration,
                          textInputAction: TextInputAction.next,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: BeeTextField(
                          label: 'Distância (opcional)',
                          controller: _distance,
                          suffixText: 'km',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [_distanceFormatter],
                          validator: _validateDistance,
                          textInputAction: TextInputAction.done,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: PickerField(
                          label: 'Data',
                          value: Formatters.date(_dateTime),
                          icon: Icons.calendar_today_outlined,
                          onTap: _pickDate,
                          errorText: _dateError,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: PickerField(
                          label: 'Hora',
                          value: Formatters.time(_dateTime),
                          icon: Icons.schedule_rounded,
                          onTap: _pickTime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  KcalEstimateCard(
                    kcal: _kcal,
                    weightKg: widget.profile.weightKg,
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
              label: 'Salvar cardio',
              icon: Icons.check_rounded,
              loading: saving,
              onPressed: _save,
            ),
          ),
        ],
      ),
    );
  }
}
