import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/design_system/tokens/tokens.dart';

/// Ícone do grupo muscular: o SVG do catálogo ou, sem SVG, um ícone
/// Material provisório (Abdômen, spec §10.3).
class GroupIcon extends StatelessWidget {
  const GroupIcon({
    super.key,
    required this.asset,
    this.size = AppSizes.iconButton,
  });

  final String? asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = asset;
    if (path == null) {
      return Icon(
        Icons.accessibility_new_rounded,
        size: size,
        color: AppColors.primary,
      );
    }
    return SvgPicture.asset(path, width: size, height: size);
  }
}
