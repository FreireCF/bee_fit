import 'package:flutter/material.dart';

import '../tokens/tokens.dart';
import 'bee_button.dart';

/// Erro de carregamento com "Tentar novamente" (spec §7.4, §11.6).
class BeeErrorState extends StatelessWidget {
  const BeeErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: AppSizes.iconMd,
              color: AppColors.error,
              semanticLabel: 'Erro',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.body.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.xl),
            BeeButton(
              label: 'Tentar novamente',
              icon: Icons.refresh_rounded,
              onPressed: onRetry,
              variant: BeeButtonVariant.secondary,
              expand: false,
            ),
          ],
        ),
      ),
    );
  }
}
