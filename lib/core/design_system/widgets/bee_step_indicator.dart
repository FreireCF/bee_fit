import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Barras de progresso de um fluxo em passos, como o cadastro (spec §12.1).
class BeeStepIndicator extends StatelessWidget {
  const BeeStepIndicator({
    super.key,
    required this.total,
    required this.current,
  }) : assert(total > 0),
       assert(current >= 1 && current <= total);

  final int total;

  /// Passo atual, começando em 1.
  final int current;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Passo $current de $total',
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 1; i <= total; i++) ...[
            if (i > 1) const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Container(
                height: AppSizes.stepIndicatorHeight,
                decoration: BoxDecoration(
                  color: i <= current ? AppColors.primary : AppColors.divider,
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
