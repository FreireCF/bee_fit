import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_choice_field.dart';
import '../../../../core/design_system/widgets/bee_segmented_control.dart';
import '../../../../core/design_system/widgets/bee_text_field.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/profile_enums.dart';
import '../profile_labels.dart';
import 'activity_level_selector.dart';
import 'goal_selector.dart';
import 'profile_form_controller.dart';

/// Campos de dados corporais, usados no Cadastro passo 2 (T05) e em
/// Editar dados (T21). Deve ficar dentro de um `Form`.
class ProfileForm extends StatelessWidget {
  const ProfileForm({
    super.key,
    required this.controller,
    this.showName = false,
  });

  final ProfileFormController controller;

  /// Mostra o campo "Nome completo" (T21 e o modo só-perfil da T05).
  final bool showName;

  static final RegExp _weightPattern = RegExp(r'^\d{0,3}([,.]\d?)?$');

  /// Até 3 dígitos e uma casa decimal ("72,5").
  static final TextInputFormatter _weightFormatter =
      TextInputFormatter.withFunction(
        (oldValue, newValue) =>
            _weightPattern.hasMatch(newValue.text) ? newValue : oldValue,
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showName) ...[
          BeeTextField(
            label: 'Nome completo',
            controller: controller.name,
            validator: Validators.name,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            autofillHints: const [AutofillHints.name],
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: BeeTextField(
                label: 'Idade',
                controller: controller.age,
                suffixText: 'anos',
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                validator: Validators.age,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: BeeTextField(
                label: 'Peso',
                controller: controller.weight,
                suffixText: 'kg',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [_weightFormatter],
                validator: Validators.weight,
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: BeeTextField(
                label: 'Altura',
                controller: controller.height,
                suffixText: 'cm',
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                validator: Validators.height,
                textInputAction: TextInputAction.done,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        BeeChoiceField<Sex>(
          label: 'Sexo',
          value: controller.sex,
          requiredMessage: 'Selecione o sexo.',
          onChanged: (v) => controller.sex = v,
          selector: (value, onSelect) => BeeSegmentedControl<Sex>(
            options: {for (final s in Sex.values) s: s.label},
            selected: value,
            onChanged: onSelect,
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        BeeChoiceField<ActivityLevel>(
          label: 'Nível de atividade',
          value: controller.activityLevel,
          requiredMessage: 'Selecione o nível de atividade.',
          onChanged: (v) => controller.activityLevel = v,
          selector: (value, onSelect) =>
              ActivityLevelSelector(selected: value, onChanged: onSelect),
        ),
        const SizedBox(height: AppSpacing.xxl),
        BeeChoiceField<Goal>(
          label: 'Objetivo',
          value: controller.goal,
          requiredMessage: 'Selecione o objetivo.',
          onChanged: (v) => controller.goal = v,
          selector: (value, onSelect) =>
              GoalSelector(selected: value, onChanged: onSelect),
        ),
      ],
    );
  }
}
