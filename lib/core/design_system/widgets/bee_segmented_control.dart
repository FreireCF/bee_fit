import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Tamanhos do [BeeSegmentedControl].
enum BeeSegmentedSize { normal, compact }

/// Controle segmentado de opções exclusivas (spec §12.1).
class BeeSegmentedControl<T> extends StatelessWidget {
  const BeeSegmentedControl({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.size = BeeSegmentedSize.normal,
  });

  /// Valor → rótulo, na ordem de exibição.
  final Map<T, String> options;

  /// `null` quando nada foi escolhido ainda.
  final T? selected;
  final ValueChanged<T> onChanged;
  final BeeSegmentedSize size;

  @override
  Widget build(BuildContext context) {
    final height = size == BeeSegmentedSize.normal
        ? AppSizes.segmentedHeight
        : AppSizes.segmentedCompactHeight;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: height < AppSizes.minTouchTarget
            ? AppSizes.minTouchTarget
            : height,
      ),
      child: Center(
        child: Container(
          height: height,
          padding: const EdgeInsets.all(AppSpacing.xxs),
          decoration: const BoxDecoration(
            color: AppColors.surfaceMuted,
            borderRadius: AppRadius.mdAll,
            border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              for (final entry in options.entries)
                Expanded(
                  child: _Segment(
                    label: entry.value,
                    selected: entry.key == selected,
                    onTap: () => onChanged(entry.key),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: kThemeAnimationDuration,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.surface : AppColors.transparent,
            borderRadius: AppRadius.smAll,
            boxShadow: selected ? AppShadows.subtle : null,
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: selected
                ? AppTypography.segmentLabelActive.copyWith(
                    color: AppColors.textPrimary,
                  )
                : AppTypography.segmentLabel.copyWith(
                    color: AppColors.textSecondary,
                  ),
          ),
        ),
      ),
    );
  }
}
