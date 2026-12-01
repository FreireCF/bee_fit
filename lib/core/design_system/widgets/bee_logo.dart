import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Logo do app. Placeholder textual até o logo oficial (spec §11.3).
///
/// Quando o logo existir, troca-se só este widget.
class BeeLogo extends StatelessWidget {
  const BeeLogo({super.key, this.size});

  /// Altura da fonte do placeholder. Padrão: a de `AppTypography.appTitle`.
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'BeeFit',
      image: true,
      excludeSemantics: true,
      child: Text(
        'BeeFit',
        style: AppTypography.appTitle.copyWith(
          color: AppColors.primary,
          fontSize: size ?? AppTypography.appTitle.fontSize,
        ),
      ),
    );
  }
}
