import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/exercise_progress_calculator.dart';
import 'history_row.dart';

/// Card com as últimas linhas do histórico do exercício (T18).
///
/// Para a lista completa (T19) use [SliverHistoryList], que constrói as
/// linhas sob demanda.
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

/// Card com todas as linhas do histórico, construídas sob demanda (T19).
class SliverHistoryList extends StatelessWidget {
  const SliverHistoryList({
    super.key,
    required this.points,
    this.recordSessionId,
  });

  /// Mais recentes primeiro.
  final List<ExerciseSessionPoint> points;
  final String? recordSessionId;

  @override
  Widget build(BuildContext context) {
    return DecoratedSliver(
      decoration: BeeCard.decoration,
      sliver: SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.sm,
        ),
        sliver: SliverList.separated(
          itemCount: points.length,
          separatorBuilder: (_, _) => const Divider(height: AppSpacing.lg),
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
            child: HistoryRow(
              point: points[i],
              isRecord: points[i].sessionId == recordSessionId,
            ),
          ),
        ),
      ),
    );
  }
}
