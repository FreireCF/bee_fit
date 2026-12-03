import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/catalog.dart';
import '../../domain/workout_session.dart';
import '../providers/workout_providers.dart';
import '../widgets/summary_stats.dart';

/// T16: resumo da sessão finalizada (spec §4.3). "Concluir" e voltar levam
/// à T12; a sessão não está mais na pilha.
class SessionSummaryScreen extends ConsumerWidget {
  const SessionSummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(lastFinishedSessionProvider);
    final catalog = ref.watch(catalogProvider);

    return Scaffold(
      body: SafeArea(
        child: switch ((session, catalog)) {
          (null, _) => BeeEmptyState(
            icon: Icons.fitness_center_rounded,
            title: 'Nenhum treino finalizado agora',
            actionLabel: 'Ir para Treinos',
            onAction: () => context.go(AppRoutes.workouts),
          ),
          (final s?, AsyncValue(value: final c?)) => _SummaryContent(
            session: s,
            catalog: c,
          ),
          (_, AsyncValue(:final error?)) => BeeErrorState(
            message: errorMessageOf(error),
            onRetry: () => ref.invalidate(catalogProvider),
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _SummaryContent extends ConsumerWidget {
  const _SummaryContent({required this.session, required this.catalog});

  final WorkoutSession session;
  final Catalog catalog;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref
        .watch(activeSessionEditorProvider)
        .title(catalog, session.groupIds);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.lg,
            AppSpacing.screenPadding,
            0,
          ),
          child: BeeHeader(
            title: 'Resumo do treino',
            subtitle: Formatters.date(session.endedAt),
            onBack: () => context.go(AppRoutes.workouts),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: AppTypography.screenTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SummaryStats(
                stats: [
                  SummaryStat(
                    icon: Icons.timer_outlined,
                    label: 'Duração',
                    value: Formatters.duration(session.duration),
                  ),
                  SummaryStat(
                    icon: Icons.fitness_center_rounded,
                    label: 'Exercícios',
                    value: '${session.exercises.length}',
                  ),
                  SummaryStat(
                    icon: Icons.format_list_numbered_rounded,
                    label: 'Séries',
                    value: '${session.totalSets}',
                  ),
                  SummaryStat(
                    icon: Icons.stacked_bar_chart_rounded,
                    label: 'Volume total',
                    value: Formatters.kg(session.totalVolume.round()),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              const BeeSectionHeader(title: 'Recordes batidos'),
              const SizedBox(height: AppSpacing.sm),
              if (session.records.isEmpty)
                Text(
                  'Nenhum recorde desta vez. Continue firme!',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                )
              else
                for (final id in session.records)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: BeeCard(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              catalog.exerciseById(id)?.name ?? id,
                              style: AppTypography.listTitle.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          BeeBadge(
                            label: Formatters.kg(
                              session.exercise(id)?.maxWeightKg ?? 0,
                            ),
                            icon: Icons.emoji_events_rounded,
                            semanticLabel: 'Recorde',
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.sm,
            AppSpacing.screenPadding,
            AppSpacing.xl,
          ),
          child: BeeButton(
            label: 'Concluir',
            onPressed: () => context.go(AppRoutes.workouts),
          ),
        ),
      ],
    );
  }
}
