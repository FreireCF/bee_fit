import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Variantes visuais do [BeeButton].
enum BeeButtonVariant { primary, success, secondary, text, destructive }

/// Botão padrão do BeeFit (spec §12.1). Altura 54, raio 12.
class BeeButton extends StatelessWidget {
  const BeeButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = BeeButtonVariant.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
  });

  final String label;

  /// `null` desabilita o botão.
  final VoidCallback? onPressed;
  final BeeButtonVariant variant;
  final IconData? icon;

  /// Mostra um indicador de progresso e ignora toques.
  final bool loading;

  /// Ocupa toda a largura disponível.
  final bool expand;

  bool get _enabled => onPressed != null;

  @override
  Widget build(BuildContext context) {
    final colors = _BeeButtonColors.resolve(variant, enabled: _enabled);

    final content = loading
        ? SizedBox.square(
            dimension: AppSizes.iconSm,
            child: CircularProgressIndicator(
              strokeWidth: AppSizes.borderThick,
              color: colors.foreground,
            ),
          )
        : Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppSizes.iconSm, color: colors.foreground),
                const SizedBox(width: AppSpacing.sm),
              ],
              // Em telas estreitas o rótulo encolhe em vez de ser cortado.
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: AppTypography.button.copyWith(
                      color: colors.foreground,
                    ),
                  ),
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      enabled: _enabled && !loading,
      label: loading ? label : null,
      excludeSemantics: loading,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: AppSizes.buttonHeight,
          minWidth: expand ? double.infinity : AppSizes.minTouchTarget,
        ),
        child: Material(
          color: colors.background,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mdAll,
            side: colors.border == null
                ? BorderSide.none
                : BorderSide(color: colors.border!),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: loading ? null : onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
              child: Center(widthFactor: expand ? null : 1, child: content),
            ),
          ),
        ),
      ),
    );
  }
}

class _BeeButtonColors {
  const _BeeButtonColors(this.background, this.foreground, [this.border]);

  final Color background;
  final Color foreground;
  final Color? border;

  static _BeeButtonColors resolve(
    BeeButtonVariant variant, {
    required bool enabled,
  }) {
    if (!enabled) {
      return switch (variant) {
        BeeButtonVariant.text => const _BeeButtonColors(
          AppColors.transparent,
          AppColors.textTertiary,
        ),
        BeeButtonVariant.secondary ||
        BeeButtonVariant.destructive => const _BeeButtonColors(
          AppColors.surface,
          AppColors.textTertiary,
          AppColors.border,
        ),
        _ => const _BeeButtonColors(AppColors.divider, AppColors.textSecondary),
      };
    }
    return switch (variant) {
      BeeButtonVariant.primary => const _BeeButtonColors(
        AppColors.primary,
        AppColors.onPrimary,
      ),
      BeeButtonVariant.success => const _BeeButtonColors(
        AppColors.success,
        AppColors.textPrimary,
      ),
      BeeButtonVariant.secondary => const _BeeButtonColors(
        AppColors.surface,
        AppColors.primary,
        AppColors.border,
      ),
      BeeButtonVariant.text => const _BeeButtonColors(
        AppColors.transparent,
        AppColors.primary,
      ),
      BeeButtonVariant.destructive => const _BeeButtonColors(
        AppColors.surface,
        AppColors.error,
        AppColors.error,
      ),
    };
  }
}
