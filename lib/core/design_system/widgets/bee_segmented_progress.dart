import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Estado de cada segmento da [BeeSegmentedProgress].
enum SegmentState { done, current, pending }

/// Barra de progresso em segmentos, como a do treino (spec §12.1, T14).
/// Verde = concluído, azul = atual, cinza = demais.
class BeeSegmentedProgress extends StatelessWidget {
  const BeeSegmentedProgress({super.key, required this.segments});

  final List<SegmentState> segments;

  static Color colorOf(SegmentState state) => switch (state) {
    SegmentState.done => AppColors.success,
    SegmentState.current => AppColors.primary,
    SegmentState.pending => AppColors.divider,
  };

  @override
  Widget build(BuildContext context) {
    final done = segments.where((s) => s == SegmentState.done).length;
    return Semantics(
      label: '$done de ${segments.length} concluídos',
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 0; i < segments.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.xxs),
            Expanded(
              child: Container(
                height: AppSizes.stepIndicatorHeight,
                decoration: BoxDecoration(
                  color: colorOf(segments[i]),
                  borderRadius: AppRadius.pillAll,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
