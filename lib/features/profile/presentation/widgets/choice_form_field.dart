import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';

/// Campo de formulário para uma escolha (sexo, nível, objetivo): rótulo,
/// o seletor e a mensagem de erro do `validator`.
class ChoiceFormField<T> extends FormField<T> {
  ChoiceFormField({
    super.key,
    required String label,
    required T? value,
    required String requiredMessage,
    required ValueChanged<T> onChanged,
    required Widget Function(T? value, ValueChanged<T> onSelect) selector,
  }) : super(
         initialValue: value,
         validator: (v) => v == null ? requiredMessage : null,
         builder: (field) {
           void select(T v) {
             field.didChange(v);
             onChanged(v);
           }

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               Text(
                 label,
                 style: AppTypography.fieldLabel.copyWith(
                   color: AppColors.textPrimary,
                 ),
               ),
               const SizedBox(height: AppSpacing.xs),
               selector(field.value, select),
               if (field.errorText != null) ...[
                 const SizedBox(height: AppSpacing.xxs),
                 Text(
                   field.errorText!,
                   style: AppTypography.caption.copyWith(
                     color: AppColors.error,
                   ),
                 ),
               ],
             ],
           );
         },
       );
}
