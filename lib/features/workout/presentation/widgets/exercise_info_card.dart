import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';
import 'exercise_thumbnail.dart';

/// Card do exercício na T14: miniatura, músculos, recorde, "Última vez" e
/// "Ver instruções" (spec §4.3).
class ExerciseInfoCard extends StatelessWidget {
  const ExerciseInfoCard({
    super.key,
    required this.muscles,
    required this.groupIcon,
    required this.lastTime,
    required this.bestWeightKg,
    required this.onInstructions,
  });

  final List<String> muscles;
  final String? groupIcon;

  /// "3×8 · 62,5 kg" ou "Primeira vez".
  final String lastTime;

  /// Maior carga já registrada; `null` esconde o badge.
  final double? bestWeightKg;
  final VoidCallback onInstructions;

  @override
  Widget build(BuildContext context) {
    final best = bestWeightKg;
    return BeeCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExerciseThumbnail(groupIcon: groupIcon, size: AppSizes.thumbnailLg),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final m in muscles) BeeChip(label: m),
                    if (best != null && best > 0)
                      BeeBadge(
                        label: Formatters.kg(best),
                        icon: Icons.emoji_events_rounded,
                        semanticLabel: 'Recorde: ${Formatters.kg(best)}',
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Última vez',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  lastTime,
                  style: AppTypography.listTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: onInstructions,
                    icon: const Icon(
                      Icons.menu_book_outlined,
                      size: AppSizes.iconSm,
                    ),
                    label: const Text('Ver instruções'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
