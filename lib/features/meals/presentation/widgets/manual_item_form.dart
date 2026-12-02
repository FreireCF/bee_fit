import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/meal_item.dart';

/// Abre o formulário de item manual e devolve o item (ou `null`).
Future<MealItem?> showManualItemSheet(BuildContext context) {
  return showModalBottomSheet<MealItem>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (context) => const ManualItemForm(),
  );
}

/// Item manual (spec §4.2): nome, gramas, kcal, proteína, carbo e gordura,
/// todos obrigatórios e ≥ 0.
class ManualItemForm extends StatefulWidget {
  const ManualItemForm({super.key});

  @override
  State<ManualItemForm> createState() => _ManualItemFormState();
}

class _ManualItemFormState extends State<ManualItemForm> {
  static final RegExp _pattern = RegExp(r'^\d{0,5}([,.]\d?)?$');

  /// Até 5 dígitos e uma casa decimal.
  static final TextInputFormatter _number = TextInputFormatter.withFunction(
    (oldValue, newValue) =>
        _pattern.hasMatch(newValue.text) ? newValue : oldValue,
  );

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _grams = TextEditingController();
  final _kcal = TextEditingController();
  final _protein = TextEditingController();
  final _carbs = TextEditingController();
  final _fat = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _grams, _kcal, _protein, _carbs, _fat]) {
      c.dispose();
    }
    super.dispose();
  }

  static double? _parse(String text) {
    final v = text.trim();
    if (v.isEmpty) return null;
    return double.tryParse(v.replaceAll(',', '.'));
  }

  static String? _validateNumber(String? value) {
    final v = _parse(value ?? '');
    if (v == null || v < 0) return 'Informe um valor (0 ou mais).';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      MealItem(
        name: _name.text.trim(),
        grams: _parse(_grams.text)!,
        kcal: _parse(_kcal.text)!,
        protein: _parse(_protein.text)!,
        carbs: _parse(_carbs.text)!,
        fat: _parse(_fat.text)!,
        source: MealItemSource.manual,
      ),
    );
  }

  Widget _numberField(
    String label,
    TextEditingController controller,
    String suffix, {
    TextInputAction action = TextInputAction.next,
  }) {
    return BeeTextField(
      label: label,
      controller: controller,
      suffixText: suffix,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [_number],
      validator: _validateNumber,
      textInputAction: action,
      onSubmitted: action == TextInputAction.done ? (_) => _submit() : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            0,
            AppSpacing.screenPadding,
            AppSpacing.screenPadding,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Adicionar item',
                  style: AppTypography.headerTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                BeeTextField(
                  label: 'Nome',
                  hint: 'Ex.: Arroz branco',
                  controller: _name,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v ?? '').trim().isEmpty
                      ? 'Informe o nome do alimento.'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _numberField('Quantidade', _grams, 'g')),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: _numberField('Calorias', _kcal, 'kcal')),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _numberField('Proteína', _protein, 'g')),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: _numberField('Carbo', _carbs, 'g')),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _numberField(
                        'Gordura',
                        _fat,
                        'g',
                        action: TextInputAction.done,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                BeeButton(
                  label: 'Adicionar',
                  icon: Icons.add_rounded,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
