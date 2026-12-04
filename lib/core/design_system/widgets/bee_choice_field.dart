import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

class BeeChoiceField<T> extends FormField<T> {
  BeeChoiceField({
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
