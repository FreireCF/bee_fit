import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

enum BeeSnackBarType { info, success, error }

void showBeeSnackBar(
  BuildContext context,
  String message, {
  BeeSnackBarType type = BeeSnackBarType.info,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final (icon, iconColor, background) = switch (type) {
    BeeSnackBarType.info => (
      Icons.info_outline_rounded,
      AppColors.onPrimary,
      AppColors.textPrimary,
    ),
    BeeSnackBarType.success => (
      Icons.check_circle_outline_rounded,
      AppColors.success,
      AppColors.textPrimary,
    ),
    BeeSnackBarType.error => (
      Icons.error_outline_rounded,
      AppColors.onPrimary,
      AppColors.error,
    ),
  };

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Row(
          children: [
            Icon(icon, size: AppSizes.iconSm, color: iconColor),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(message)),
          ],
        ),
        action: actionLabel != null && onAction != null
            ? SnackBarAction(
                label: actionLabel,
                onPressed: onAction,
                textColor: type == BeeSnackBarType.error
                    ? AppColors.onPrimary
                    : AppColors.highlight,
              )
            : null,
      ),
    );
}
