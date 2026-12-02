import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Botão circular de ícone, como o "voltar" dos cabeçalhos (spec §12.1).
///
/// A área de toque tem no mínimo 44 px, mesmo quando o círculo é menor.
class BeeIconButton extends StatelessWidget {
  const BeeIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.size = AppSizes.iconButton,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  /// Descrição lida pelo leitor de tela (ex.: "Voltar").
  final String semanticLabel;

  /// Diâmetro do círculo.
  final double size;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final touch = size < AppSizes.minTouchTarget
        ? AppSizes.minTouchTarget
        : size;

    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      label: semanticLabel,
      onTap: onPressed,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: touch,
        child: Center(
          child: Material(
            color: AppColors.surface,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onPressed,
              child: SizedBox.square(
                dimension: size,
                child: Icon(
                  icon,
                  size: AppSizes.iconMd,
                  color: enabled
                      ? AppColors.textPrimary
                      : AppColors.textTertiary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
