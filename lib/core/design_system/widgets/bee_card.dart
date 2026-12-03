import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Card base do BeeFit: fundo branco, borda, raio 16 e sombra (spec §12.1).
class BeeCard extends StatelessWidget {
  const BeeCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
    this.onTap,
    this.selected = false,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Borda e fundo na cor primária.
  final bool selected;

  /// Fundo alternativo. Use somente tokens de [AppColors].
  final Color? color;

  /// Fundo, borda, raio e sombra do card, para listas longas em slivers
  /// (`DecoratedSliver`), que constroem as linhas sob demanda.
  static const BoxDecoration decoration = BoxDecoration(
    color: AppColors.surface,
    borderRadius: AppRadius.lgAll,
    border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
    boxShadow: AppShadows.card,
  );

  @override
  Widget build(BuildContext context) {
    final background = selected
        ? AppColors.primarySoft
        : (color ?? AppColors.surface);
    final side = selected
        ? const BorderSide(
            color: AppColors.primary,
            width: AppSizes.borderThick,
          )
        : const BorderSide(color: AppColors.border);

    return Semantics(
      selected: onTap != null ? selected : null,
      button: onTap != null,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          borderRadius: AppRadius.lgAll,
          boxShadow: AppShadows.card,
        ),
        child: Material(
          color: background,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.lgAll,
            side: side,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
