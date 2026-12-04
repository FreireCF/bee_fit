import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import 'group_icon.dart';

class ExerciseThumbnail extends StatelessWidget {
  const ExerciseThumbnail({
    super.key,
    required this.groupIcon,
    this.size = AppSizes.thumbnailSm,
  });

  final String? groupIcon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.primarySoft,
          borderRadius: AppRadius.mdAll,
        ),
        child: GroupIcon(asset: groupIcon, size: size * 0.6),
      ),
    );
  }
}
