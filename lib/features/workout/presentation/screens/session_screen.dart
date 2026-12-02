import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/active_session.dart';
import '../../domain/catalog.dart';
import '../providers/active_session_controller.dart';
import '../providers/workout_providers.dart';
import '../session_actions.dart';
import '../widgets/exercise_list_card.dart';
import '../widgets/rest_timer.dart';
import '../workout_labels.dart';

/// T13: lista de exercícios da sessão, em seções por grupo (spec §4.3).
///
/// Voltar leva à T12 sem perder a sessão. Finalizar e Descartar têm
/// confirmação própria.
class SessionScreen extends ConsumerWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(activeSessionControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final catalog = ref.watch(catalogProvider);
    final session = ref.watch(activeSessionProvider);

    return Scaffold(
      body: SafeArea(
        child: switch ((catalog, session)) {
          (AsyncValue(:final error?), _) ||
          (_, AsyncValue(:final error?)) => BeeErrorState(
            message: errorMessageOf(error),
            onRetry: () {
              ref.invalidate(catalogProvider);
              ref.invalidate(activeSessionProvider);
            },
          ),
          (AsyncValue(value: final c?), AsyncData(value: final s?)) =>
            _SessionContent(catalog: c, session: s),
          (AsyncValue(hasValue: true), AsyncData(value: null)) =>
            const _NoSession(),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _NoSession extends StatelessWidget {
  const _NoSession();

  @override
  Widget build(BuildContext context) {
    return BeeEmptyState(
      icon: Icons.fitness_center_rounded,
      title: 'Nenhum treino em andamento',
      message: 'Escolha os grupos musculares para começar.',
      actionLabel: 'Ir para Treinos',
      onAction: () => context.go(AppRoutes.workouts),
    );
  }
}

class _SessionContent extends ConsumerWidget {
  const _SessionContent({required this.catalog, required this.session});

  final Catalog catalog;
  final ActiveSession session;

  Future<void> _finish(BuildContext context, WidgetRef ref) async {
    if (!session.hasAnyDoneSet) {
      showBeeSnackBar(context, 'Registre ao menos uma série para finalizar');
      return;
    }
    if (session.hasExerciseWithoutDoneSet) {
      final confirmed = await showBeeConfirmDialog(
        context,
        title: 'Finalizar treino?',
        message: 'Alguns exercícios não foram feitos. Finalizar mesmo assim?',
        confirmLabel: 'Finalizar',
      );
      if (!confirmed) return;
    }
    final saved = await ref
        .read(activeSessionControllerProvider.notifier)
        .finish();
    if (saved != null && context.mounted) {
      context.go(AppRoutes.sessionSummary);
    }
  }

  Future<void> _discard(BuildContext context, WidgetRef ref) async {
    final confirmed = await showBeeConfirmDialog(
      context,
      title: 'Descartar treino?',
      message: 'As séries registradas serão perdidas.',
      confirmLabel: 'Descartar',
      destructive: true,
    );
    if (!confirmed) return;
    await ref.read(activeSessionControllerProvider.notifier).discard();
    if (context.mounted) context.go(AppRoutes.workouts);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(sessionStatusResolverProvider);
    final title = ref
        .watch(activeSessionEditorProvider)
        .title(catalog, session.groupIds);
    final busy = ref.watch(activeSessionControllerProvider).isLoading;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.lg,
            AppSpacing.lg,
            0,
          ),
          child: BeeHeader(
            title: title,
            subtitle:
                '${status.doneExercises(session)} de '
                '${session.exercises.length} concluídos',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RestTimer(lastSetAt: session.lastSetAt),
                PopupMenuButton<void>(
                  tooltip: 'Mais opções',
                  icon: const Icon(
                    Icons.more_vert_rounded,
                    size: AppSizes.iconMd,
                    color: AppColors.textPrimary,
                    semanticLabel: 'Mais opções',
                  ),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      onTap: () => _discard(context, ref),
                      child: const Text('Descartar treino'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            children: [
              for (final groupId in session.groupIds) ..._section(groupId),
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
          child: Row(
            children: [
              Expanded(
                child: BeeButton(
                  label: 'Exercício',
                  icon: Icons.add_rounded,
                  variant: BeeButtonVariant.success,
                  onPressed: busy
                      ? null
                      : () => addExerciseToSession(context, ref),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: BeeButton(
                  label: 'Finalizar',
                  icon: Icons.flag_rounded,
                  loading: busy,
                  onPressed: () => _finish(context, ref),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _section(String groupId) {
    final group = catalog.groupById(groupId);
    final items = [
      for (final active in session.exercises)
        if (catalog.exerciseById(active.exerciseId)?.groupId == groupId) active,
    ];
    if (items.isEmpty) return const [];
    return [
      Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: BeeSectionHeader(title: group?.name ?? groupId),
      ),
      for (final active in items)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: _ExerciseItem(
            exercise: catalog.exerciseById(active.exerciseId)!,
            active: active,
            groupIcon: group?.iconAsset,
          ),
        ),
    ];
  }
}

class _ExerciseItem extends ConsumerWidget {
  const _ExerciseItem({
    required this.exercise,
    required this.active,
    required this.groupIcon,
  });

  final Exercise exercise;
  final ActiveExercise active;
  final String? groupIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(sessionStatusResolverProvider).statusOf(active);
    return ExerciseListCard(
      name: exercise.name,
      detail: WorkoutLabels.exerciseDetail(exercise, active, status),
      status: status,
      groupIcon: groupIcon,
      onTap: () => context.push(AppRoutes.exercise(exercise.id)),
    );
  }
}
