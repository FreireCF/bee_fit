import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

class BeeLogo extends StatelessWidget {
  const BeeLogo({super.key, this.size});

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
