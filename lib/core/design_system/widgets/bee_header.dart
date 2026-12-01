import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../tokens/tokens.dart';
import 'bee_icon_button.dart';

/// Cabeçalho das telas empilhadas: voltar, título, subtítulo e ação à direita
/// (spec §12.1).
class BeeHeader extends StatelessWidget {
  const BeeHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = true,
    this.onBack,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final bool showBack;

  /// Substitui o padrão (`context.pop()`).
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack) ...[
          BeeIconButton(
            icon: Icons.chevron_left_rounded,
            semanticLabel: 'Voltar',
            onPressed: onBack ?? () => context.pop(),
          ),
          const SizedBox(width: AppSpacing.md),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headerTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headerSubtitle.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.lg),
          trailing!,
        ],
      ],
    );
  }
}
