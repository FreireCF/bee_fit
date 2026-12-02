import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';

/// Campo de descrição da refeição com "Analisar" e câmera (T08).
class MealInputBar extends StatelessWidget {
  const MealInputBar({
    super.key,
    required this.controller,
    required this.enabled,
    required this.onSubmit,
    required this.onCamera,
  });

  final TextEditingController controller;

  /// `false` durante a análise.
  final bool enabled;
  final VoidCallback onSubmit;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: BeeTextField(
            label: 'O que você comeu?',
            hint: 'Ex.: 2 ovos mexidos e 1 pão francês',
            controller: controller,
            enabled: enabled,
            textInputAction: TextInputAction.send,
            textCapitalization: TextCapitalization.sentences,
            onSubmitted: (_) => onSubmit(),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        _SquareAction(
          icon: Icons.auto_awesome_rounded,
          semanticLabel: 'Analisar descrição',
          onPressed: enabled ? onSubmit : null,
          primary: true,
        ),
        const SizedBox(width: AppSpacing.sm),
        _SquareAction(
          icon: Icons.photo_camera_outlined,
          semanticLabel: 'Analisar foto',
          onPressed: enabled ? onCamera : null,
        ),
      ],
    );
  }
}

class _SquareAction extends StatelessWidget {
  const _SquareAction({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.primary = false,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: true,
      child: Material(
        color: !enabled
            ? AppColors.surfaceMuted
            : primary
            ? AppColors.primary
            : AppColors.primarySoft,
        borderRadius: AppRadius.mdAll,
        child: InkWell(
          onTap: onPressed,
          borderRadius: AppRadius.mdAll,
          child: SizedBox.square(
            dimension: AppSizes.buttonHeight,
            child: Icon(
              icon,
              size: AppSizes.iconMd,
              color: !enabled
                  ? AppColors.textTertiary
                  : primary
                  ? AppColors.onPrimary
                  : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
