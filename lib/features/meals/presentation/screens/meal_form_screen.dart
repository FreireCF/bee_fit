import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/services/image_picker_service.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/meal.dart';
import '../providers/meal_form_controller.dart';
import '../widgets/analysis_result_card.dart';
import '../widgets/manual_item_form.dart';
import '../widgets/meal_input_bar.dart';
import '../widgets/meal_items_sheet.dart';
import '../widgets/meal_type_selector.dart';
import '../widgets/photo_source_sheet.dart';

/// T08 (nova) e T09 (edição) de refeição (spec §4.2). Fica no navigator
/// raiz, sem barra inferior; voltar leva à origem real (spec §6).
class MealFormScreen extends ConsumerWidget {
  const MealFormScreen({super.key, this.mealId, this.date, this.type});

  /// Id da refeição em edição (T09); `null` na T08.
  final String? mealId;

  /// `?data=aaaa-MM-dd` e `?tipo=` da T08.
  final String? date;
  final String? type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = mealFormControllerProvider(
      mealId: mealId,
      date: date,
      type: type,
    );
    final form = ref.watch(provider);
    final title = mealId == null ? 'Adicionar refeição' : 'Editar refeição';

    return Scaffold(
      body: SafeArea(
        child: switch (form) {
          AsyncValue(:final error?) => Column(
            children: [
              _Header(title: title),
              Expanded(
                child: BeeErrorState(
                  message: errorMessageOf(error),
                  onRetry: () => ref.invalidate(provider),
                ),
              ),
            ],
          ),
          AsyncValue(value: final s?) => _MealForm(
            provider: provider,
            title: title,
            isEditing: s.isEditing,
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, this.onBack});

  final String title;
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
      child: BeeHeader(title: title, onBack: onBack),
    );
  }
}

class _MealForm extends ConsumerStatefulWidget {
  const _MealForm({
    required this.provider,
    required this.title,
    required this.isEditing,
  });

  final MealFormControllerProvider provider;
  final String title;
  final bool isEditing;

  @override
  ConsumerState<_MealForm> createState() => _MealFormState();
}

class _MealFormState extends ConsumerState<_MealForm> {
  final _text = TextEditingController();
  String? _dateError;
  bool _leaving = false;

  MealFormController get _controller => ref.read(widget.provider.notifier);
  MealFormState get _state => ref.read(widget.provider).requireValue;

  @override
  void initState() {
    super.initState();
    _text.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  bool _hasUnsaved(MealFormState s) => widget.isEditing
      ? s.isDirty
      : s.items.isNotEmpty || _text.text.trim().isNotEmpty;

  /// Nova análise com itens já existentes pede confirmação (spec §4.2).
  Future<bool> _confirmReplace() async {
    if (_state.items.isEmpty) return true;
    return showBeeConfirmDialog(
      context,
      title: 'Substituir os itens atuais?',
      message: 'Os itens da nova análise vão substituir os itens atuais.',
      confirmLabel: 'Substituir',
      cancelLabel: 'Manter itens',
    );
  }

  Future<void> _analyzeText([String? text]) async {
    final description = (text ?? _text.text).trim();
    if (description.isEmpty) return;
    FocusScope.of(context).unfocus();
    if (!await _confirmReplace() || !mounted) return;
    final ok = await _controller.analyzeText(description);
    if (ok && mounted) _text.clear();
  }

  Future<void> _analyzePhoto() async {
    FocusScope.of(context).unfocus();
    final source = await showPhotoSourceSheet(context);
    if (source == null || !mounted) return;
    if (!await _confirmReplace() || !mounted) return;
    final Uint8List? bytes;
    try {
      bytes = await ref.read(imagePickerServiceProvider).pick(source);
    } catch (_) {
      if (mounted) {
        showBeeSnackBar(
          context,
          'Não foi possível abrir a câmera ou a galeria.',
          type: BeeSnackBarType.error,
        );
      }
      return;
    }
    if (bytes == null || !mounted) return;
    await _controller.analyzePhoto(bytes);
  }

  void _retry() {
    final s = _state;
    if (s.failedAnalysis == MealSource.photo) {
      _analyzePhoto();
    } else if (s.lastText != null) {
      // A confirmação de substituir não se repete: o usuário já confirmou.
      _controller.analyzeText(s.lastText!);
    }
  }

  Future<void> _addManual() async {
    final item = await showManualItemSheet(context);
    if (item != null) _controller.addManualItem(item);
  }

  Future<void> _pickDate() async {
    final now = ref.read(clockProvider)();
    final current = _state.dateTime;
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isAfter(now) ? now : current,
      firstDate: DateTime(now.year - 1, now.month, now.day),
      lastDate: now,
    );
    if (picked == null) return;
    _controller.setDateTime(
      DateTime(
        picked.year,
        picked.month,
        picked.day,
        current.hour,
        current.minute,
      ),
    );
    setState(() => _dateError = null);
  }

  Future<void> _pickTime() async {
    final current = _state.dateTime;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (picked == null) return;
    _controller.setDateTime(
      DateTime(
        current.year,
        current.month,
        current.day,
        picked.hour,
        picked.minute,
      ),
    );
    setState(() => _dateError = null);
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final future = _state.dateTime.isAfter(ref.read(clockProvider)());
    setState(
      () => _dateError = future ? MealFormController.futureMessage : null,
    );
    if (future) return;
    try {
      await _controller.save();
    } on AppException catch (e) {
      if (mounted) {
        showBeeSnackBar(context, e.message, type: BeeSnackBarType.error);
      }
      return;
    }
    if (!mounted) return;
    showBeeSnackBar(
      context,
      widget.isEditing ? 'Alterações salvas' : 'Refeição registrada',
      type: BeeSnackBarType.success,
    );
    _leave();
  }

  Future<void> _delete() async {
    final confirmed = await showBeeConfirmDialog(
      context,
      title: 'Excluir refeição?',
      message: 'Esta ação não pode ser desfeita.',
      confirmLabel: 'Excluir',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    try {
      await _controller.delete();
    } on AppException catch (e) {
      if (mounted) {
        showBeeSnackBar(context, e.message, type: BeeSnackBarType.error);
      }
      return;
    }
    if (!mounted) return;
    showBeeSnackBar(context, 'Refeição excluída');
    _leave();
  }

  /// `pop` direto não consulta o `PopScope`.
  void _leave() {
    _leaving = true;
    context.pop();
  }

  Future<void> _confirmDiscard() async {
    final discard = await showBeeDiscardDialog(
      context,
      title: widget.isEditing ? 'Descartar alterações?' : 'Descartar refeição?',
    );
    if (discard && mounted) _leave();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(widget.provider).requireValue;
    final busy = s.analysis == AnalysisStatus.loading;

    return PopScope(
      canPop: _leaving || !_hasUnsaved(s),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: Column(
        children: [
          _Header(
            title: widget.title,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                MealInputBar(
                  controller: _text,
                  enabled: !busy,
                  onSubmit: _analyzeText,
                  onCamera: _analyzePhoto,
                ),
                const SizedBox(height: AppSpacing.lg),
                AnalysisResultCard(
                  status: s.analysis,
                  items: s.currentItems,
                  error: s.analysisError,
                  note: s.note,
                  onRetry: s.canRetry ? _retry : null,
                  onAddManual: _addManual,
                  onEditItems: () =>
                      showMealItemsSheet(context, widget.provider),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const BeeSectionHeader(title: 'Tipo de refeição'),
                const SizedBox(height: AppSpacing.sm),
                MealTypeSelector(
                  selected: s.type,
                  onChanged: busy ? (_) {} : _controller.setType,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: BeePickerField(
                        label: 'Data',
                        value: Formatters.date(s.dateTime),
                        icon: Icons.calendar_today_outlined,
                        onTap: _pickDate,
                        errorText: _dateError,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: BeePickerField(
                        label: 'Hora',
                        value: Formatters.time(s.dateTime),
                        icon: Icons.schedule_rounded,
                        onTap: _pickTime,
                      ),
                    ),
                  ],
                ),
                if (widget.isEditing) ...[
                  const SizedBox(height: AppSpacing.xxl),
                  BeeButton(
                    label: 'Excluir refeição',
                    icon: Icons.delete_outline_rounded,
                    variant: BeeButtonVariant.destructive,
                    onPressed: busy || s.saving ? null : _delete,
                  ),
                ],
              ],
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
              label: widget.isEditing
                  ? 'Salvar alterações'
                  : 'Registrar refeição',
              icon: Icons.check_rounded,
              loading: s.saving,
              onPressed: busy ? null : _save,
            ),
          ),
        ],
      ),
    );
  }
}
