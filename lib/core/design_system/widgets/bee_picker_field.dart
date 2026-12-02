import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Campo de data ou hora que abre o seletor ao tocar (cardio, refeição).
class BeePickerField extends StatelessWidget {
  const BeePickerField({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    this.errorText,
  });

  final String label;

  /// Texto já formatado (ex.: "28/09/2026", "08:40").
  final String value;
  final IconData icon;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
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
        Semantics(
          button: true,
          label: '$label: $value',
          excludeSemantics: true,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppRadius.mdAll,
            child: InputDecorator(
              decoration: InputDecoration(
                errorText: errorText,
                errorMaxLines: 2,
                suffixIcon: Icon(
                  icon,
                  size: AppSizes.iconSm,
                  color: AppColors.textSecondary,
                ),
              ),
              // Uma linha só: em telas estreitas o valor encolhe.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  value,
                  maxLines: 1,
                  style: AppTypography.fieldInput.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
