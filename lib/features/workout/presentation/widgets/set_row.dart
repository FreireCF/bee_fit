import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/active_session.dart';
import '../../domain/workout_session.dart';

/// Linha da tabela de séries (T14): número, reps, carga e check.
///
/// Série feita mostra os valores; série não feita mostra campos com a dica
/// "anterior N" (a mesma série da última sessão).
class SetRow extends StatefulWidget {
  const SetRow({
    super.key,
    required this.index,
    required this.set,
    required this.previous,
    required this.isCurrent,
    required this.onRepsChanged,
    required this.onWeightChanged,
    required this.onToggle,
  });

  final int index;
  final ActiveSet set;
  final SetEntry? previous;

  /// Primeira série ainda não feita: fica em destaque.
  final bool isCurrent;
  final ValueChanged<int?> onRepsChanged;
  final ValueChanged<double?> onWeightChanged;
  final VoidCallback onToggle;

  @override
  State<SetRow> createState() => _SetRowState();
}

class _SetRowState extends State<SetRow> {
  static final RegExp _weightPattern = RegExp(r'^\d{0,3}([,.]\d?)?$');

  late final TextEditingController _reps = TextEditingController(
    text: _repsText(widget.set),
  );
  late final TextEditingController _weight = TextEditingController(
    text: _weightText(widget.set),
  );
  final FocusNode _repsFocus = FocusNode();
  final FocusNode _weightFocus = FocusNode();

  static String _repsText(ActiveSet s) => s.reps?.toString() ?? '';
  static String _weightText(ActiveSet s) =>
      s.weightKg == null ? '' : Formatters.decimal(s.weightKg!);

  @override
  void didUpdateWidget(SetRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Atualiza com o valor salvo, sem atrapalhar quem está digitando.
    if (!_repsFocus.hasFocus && _reps.text != _repsText(widget.set)) {
      _reps.text = _repsText(widget.set);
    }
    if (!_weightFocus.hasFocus && _weight.text != _weightText(widget.set)) {
      _weight.text = _weightText(widget.set);
    }
  }

  @override
  void dispose() {
    _reps.dispose();
    _weight.dispose();
    _repsFocus.dispose();
    _weightFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final set = widget.set;
    final number = widget.index + 1;
    final previous = widget.previous;

    return SizedBox(
      height: AppSizes.setRowHeight,
      child: Row(
        children: [
          SizedBox(
            width: AppSizes.minTouchTarget,
            child: Center(
              child: _SetNumber(number: number, highlight: widget.isCurrent),
            ),
          ),
          Expanded(
            child: set.done
                ? _Value(set.reps?.toString() ?? '–')
                : _NumberField(
                    controller: _reps,
                    focusNode: _repsFocus,
                    semanticLabel: 'Reps da série $number',
                    hint: previous == null ? null : 'anterior ${previous.reps}',
                    highlight: widget.isCurrent,
                    keyboardType: TextInputType.number,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    onChanged: (t) => widget.onRepsChanged(int.tryParse(t)),
                  ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: set.done
                ? _Value(
                    set.weightKg == null
                        ? '–'
                        : Formatters.decimal(set.weightKg!),
                  )
                : _NumberField(
                    controller: _weight,
                    focusNode: _weightFocus,
                    semanticLabel: 'Carga em kg da série $number',
                    hint: previous == null
                        ? null
                        : 'anterior ${Formatters.decimal(previous.weightKg)}',
                    highlight: widget.isCurrent,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    formatters: [
                      TextInputFormatter.withFunction(
                        (old, value) =>
                            _weightPattern.hasMatch(value.text) ? value : old,
                      ),
                    ],
                    onChanged: (t) =>
                        widget.onWeightChanged(Validators.parseDecimal(t)),
                  ),
          ),
          SizedBox(
            width: AppSizes.minTouchTarget + AppSpacing.sm,
            child: Center(
              child: _CheckButton(
                done: set.done,
                number: number,
                onTap: widget.onToggle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SetNumber extends StatelessWidget {
  const _SetNumber({required this.number, required this.highlight});

  final int number;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      '$number',
      style: AppTypography.tableNumber.copyWith(
        color: highlight ? AppColors.onPrimary : AppColors.textSecondary,
      ),
    );
    if (!highlight) return text;
    return Container(
      width: AppSizes.optionIconBox,
      height: AppSizes.optionIconBox,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      child: text,
    );
  }
}

class _Value extends StatelessWidget {
  const _Value(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: AppTypography.tableNumber.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.focusNode,
    required this.semanticLabel,
    required this.hint,
    required this.highlight,
    required this.keyboardType,
    required this.formatters,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String semanticLabel;
  final String? hint;
  final bool highlight;
  final TextInputType keyboardType;
  final List<TextInputFormatter> formatters;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    // A célula inteira é a área de toque (RNF07): tocar fora do texto
    // também foca o campo.
    return MergeSemantics(
      child: Semantics(
        label: semanticLabel,
        textField: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: focusNode.requestFocus,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            decoration: BoxDecoration(
              color: highlight ? AppColors.primarySoft : AppColors.surfaceMuted,
              borderRadius: AppRadius.mdAll,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: keyboardType,
                  inputFormatters: formatters,
                  onChanged: onChanged,
                  textAlign: TextAlign.center,
                  onTapOutside: (_) => focusNode.unfocus(),
                  style: AppTypography.tableNumber.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    hintText: '–',
                  ),
                ),
                if (hint != null)
                  Text(
                    hint!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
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

class _CheckButton extends StatelessWidget {
  const _CheckButton({
    required this.done,
    required this.number,
    required this.onTap,
  });

  final bool done;
  final int number;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      button: true,
      checked: done,
      label: done
          ? 'Desmarcar série $number'
          : 'Marcar série $number como feita',
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: AppSizes.minTouchTarget / 2,
        child: SizedBox.square(
          dimension: AppSizes.minTouchTarget,
          child: Center(
            child: AnimatedContainer(
              duration: kThemeAnimationDuration,
              width: AppSizes.optionIconBox,
              height: AppSizes.optionIconBox,
              decoration: BoxDecoration(
                color: done ? AppColors.success : AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: done ? AppColors.success : AppColors.divider,
                  width: AppSizes.borderThick,
                ),
              ),
              child: Icon(
                Icons.check_rounded,
                size: AppSizes.iconSm,
                color: done ? AppColors.onPrimary : AppColors.textTertiary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
