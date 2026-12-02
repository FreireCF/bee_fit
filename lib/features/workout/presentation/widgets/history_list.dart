import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/exercise_progress_calculator.dart';
import 'history_row.dart';

/// Card com as linhas do histórico do exercício (T18 e T19).
class HistoryList extends StatelessWidget {
  const HistoryList({super.key, required this.points, this.recordSessionId});

  /// Mais recentes primeiro.
  final List<ExerciseSessionPoint> points;
  final String? recordSessionId;

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        children: [
          for (var i = 0; i < points.length; i++) ...[
            if (i > 0) const Divider(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
              child: HistoryRow(
                point: points[i],
                isRecord: points[i].sessionId == recordSessionId,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
