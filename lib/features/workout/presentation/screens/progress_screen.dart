import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../domain/catalog.dart';
import '../../domain/exercise_progress_calculator.dart';
import '../providers/progress_providers.dart';
import '../providers/workout_providers.dart';
import '../widgets/exercise_picker.dart';
import '../widgets/history_list.dart';
import '../widgets/stat_card.dart';
import '../workout_labels.dart';

/// Linhas de "Últimos treinos" na T18.
const int _recentCount = 3;

/// T18: progresso por exercício (spec §4.5). Aberta pela T14 (com o
/// exercício atual) ou pela T12 (com o treinado mais recentemente); voltar
/// leva à origem.
class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key, this.exerciseId});

  /// Exercício pedido pela rota; `null` usa o treinado mais recentemente.
  final String? exerciseId;

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  String? _selected;
  ProgressMetric _metric = ProgressMetric.weight;
  ProgressPeriod _period = ProgressPeriod.threeMonths;

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(catalogProvider);
    final trained = ref.watch(trainedExercisesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.lg,
                AppSpacing.screenPadding,
                0,
              ),
              child: BeeHeader(
                title: 'Progresso',
                subtitle: 'Histórico de treino',
              ),
            ),
            Expanded(
              child: switch ((catalog, trained)) {
                (AsyncValue(:final error?), _) ||
                (_, AsyncValue(:final error?)) => BeeErrorState(
                  message: errorMessageOf(error),
                  onRetry: () {
                    ref.invalidate(catalogProvider);
                    ref.invalidate(finishedSessionsProvider);
                  },
                ),
                (AsyncValue(value: final c?), AsyncValue(value: final ids?)) =>
                  _body(c, ids),
                _ => const BeeLoading(),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(Catalog catalog, List<String> trained) {
    final exerciseId = _selected ?? widget.exerciseId ?? trained.firstOrNull;
    if (exerciseId == null) {
      return const BeeEmptyState(
        icon: Icons.show_chart_rounded,
        title: 'Finalize um treino para ver seu progresso',
      );
    }
    return _ProgressContent(
      catalog: catalog,
      trained: trained,
      exerciseId: exerciseId,
      metric: _metric,
      period: _period,
      onExerciseChanged: (id) => setState(() => _selected = id),
      onMetricChanged: (m) => setState(() => _metric = m),
      onPeriodChanged: (p) => setState(() => _period = p),
    );
  }
}

class _ProgressContent extends ConsumerWidget {
  const _ProgressContent({
    required this.catalog,
    required this.trained,
    required this.exerciseId,
    required this.metric,
    required this.period,
    required this.onExerciseChanged,
    required this.onMetricChanged,
    required this.onPeriodChanged,
  });

  final Catalog catalog;
  final List<String> trained;
  final String exerciseId;
  final ProgressMetric metric;
  final ProgressPeriod period;
  final ValueChanged<String> onExerciseChanged;
  final ValueChanged<ProgressMetric> onMetricChanged;
  final ValueChanged<ProgressPeriod> onPeriodChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(exerciseProgressProvider(exerciseId));
    final now = ref.watch(clockProvider)();

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        ExercisePicker(
          catalog: catalog,
          selectedId: exerciseId,
          exerciseIds: trained,
          onChanged: onExerciseChanged,
        ),
        const SizedBox(height: AppSpacing.lg),
        ...progress.when(
          loading: () => const [
            SizedBox(height: AppSizes.chartHeight, child: BeeLoading()),
          ],
          error: (error, _) => [
            BeeErrorState(
              message: errorMessageOf(error),
              onRetry: () => ref.invalidate(finishedSessionsProvider),
            ),
          ],
          data: (data) => data.isEmpty
              ? const [
                  BeeEmptyState(
                    icon: Icons.show_chart_rounded,
                    title: 'Finalize um treino para ver seu progresso',
                    message:
                        'Este exercício ainda não tem treinos finalizados.',
                  ),
                ]
              : [
                  BeeSegmentedControl<ProgressMetric>(
                    options: WorkoutLabels.metrics,
                    selected: metric,
                    onChanged: onMetricChanged,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  StatCard(
                    metric: metric,
                    period: period,
                    onPeriodChanged: onPeriodChanged,
                    stats: ref
                        .watch(exerciseProgressCalculatorProvider)
                        .stats(data.points, metric, period, now),
                    now: now,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  BeeSectionHeader(
                    title: 'Últimos treinos',
                    actionLabel: 'Ver tudo',
                    onAction: () =>
                        context.push(AppRoutes.progressHistoryOf(exerciseId)),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  HistoryList(
                    points: data.points.take(_recentCount).toList(),
                    recordSessionId: data.recordSessionId,
                  ),
                ],
        ),
      ],
    );
  }
}
