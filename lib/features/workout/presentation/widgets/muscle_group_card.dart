import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import 'group_icon.dart';

/// Cartão de grupo muscular da T12 (a altura vem da grade), com estado selecionado
/// (migrado de `lib/core/widgets/muscle_group_card.dart`, mantendo o efeito
/// de escala ao tocar).
class MuscleGroupCard extends StatefulWidget {
  const MuscleGroupCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.selected,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String? iconAsset;
  final bool selected;

  /// `null` desabilita (ex.: com treino em andamento).
  final VoidCallback? onTap;

  @override
  State<MuscleGroupCard> createState() => _MuscleGroupCardState();
}

class _MuscleGroupCardState extends State<MuscleGroupCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${widget.title}, ${widget.subtitle}',
      selected: widget.selected,
      button: true,
      enabled: widget.onTap != null,
      excludeSemantics: true,
      child: Listener(
        onPointerDown: widget.onTap == null ? null : (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: _pressed ? 0.97 : 1,
          duration: kThemeChangeDuration,
          curve: Curves.easeOut,
          child: Opacity(
            opacity: widget.onTap == null && !widget.selected ? 0.5 : 1,
            child: BeeCard(
              selected: widget.selected,
              onTap: widget.onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GroupIcon(asset: widget.iconAsset),
                      const Spacer(),
                      if (widget.selected)
                        const Icon(
                          Icons.check_circle_rounded,
                          size: AppSizes.iconMd,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    widget.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.cardSubtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
