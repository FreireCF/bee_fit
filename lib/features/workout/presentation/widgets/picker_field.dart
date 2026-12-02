import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';

/// Campo de data ou hora que abre o seletor ao tocar (T17).
class PickerField extends StatelessWidget {
  const PickerField({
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
              child: Text(
                value,
                style: AppTypography.fieldInput.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
