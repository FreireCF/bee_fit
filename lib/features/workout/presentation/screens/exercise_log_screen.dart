import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/active_session.dart';
import '../../domain/catalog.dart';
import '../../domain/exercise_history.dart';
import '../../domain/session_status_resolver.dart';
import '../providers/active_session_controller.dart';
import '../providers/workout_providers.dart';
import '../session_actions.dart';
import '../widgets/exercise_info_card.dart';
import '../widgets/instructions_sheet.dart';
import '../widgets/rest_timer.dart';
import '../widgets/sets_table.dart';
import '../workout_labels.dart';

/// T14: registro de séries de um exercício da sessão (spec §4.3).
///
/// Cada alteração é salva na sessão em andamento, sem botão salvar.
/// Voltar leva à T13.
class ExerciseLogScreen extends ConsumerWidget {
  const ExerciseLogScreen({super.key, required this.exerciseId});

  final String exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          (AsyncValue(value: final c?), AsyncData(value: final s?))
              when s.contains(exerciseId) &&
                  c.exerciseById(exerciseId) != null =>
            _LogContent(
              catalog: c,
              session: s,
              exercise: c.exerciseById(exerciseId)!,
            ),
          (AsyncValue(hasValue: true), AsyncData()) => BeeEmptyState(
            icon: Icons.fitness_center_rounded,
            title: 'Este exercício não está no treino em andamento',
            actionLabel: 'Ir para Treinos',
            onAction: () => context.go(AppRoutes.workouts),
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _LogContent extends ConsumerWidget {
  const _LogContent({
    required this.catalog,
    required this.session,
    required this.exercise,
  });

  final Catalog catalog;
  final ActiveSession session;
  final Exercise exercise;

  void _toggle(BuildContext context, WidgetRef ref, int index) {
    final ok = ref
        .read(activeSessionControllerProvider.notifier)
        .toggleSet(exercise.id, index);
    if (ok) {
      HapticFeedback.lightImpact();
    } else {
      showBeeSnackBar(context, 'Preencha reps e carga para marcar a série.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(activeSessionControllerProvider.notifier);
    final editor = ref.watch(activeSessionEditorProvider);
    final resolver = ref.watch(sessionStatusResolverProvider);
    final history =
        ref.watch(exerciseHistoryProvider(exercise.id)).value ??
        ExerciseHistory(exercise.id, const []);
    final group = catalog.groupById(exercise.groupId);
    final active = session.exercise(exercise.id)!;
    final position = session.indexOf(exercise.id);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.lg,
            AppSpacing.screenPadding,
            0,
          ),
          child: Column(
            children: [
              BeeHeader(
                title: exercise.name,
                subtitle:
                    '${group?.name ?? ''} · exercício ${position + 1} de '
                    '${session.exercises.length}',
                trailing: RestTimer(lastSetAt: session.lastSetAt),
              ),
              const SizedBox(height: AppSpacing.lg),
              BeeSegmentedProgress(
                segments: [
                  for (final e in session.exercises)
                    if (e.exerciseId == exercise.id)
                      SegmentState.current
                    else if (resolver.statusOf(e) == ExerciseStatus.done)
                      SegmentState.done
                    else
                      SegmentState.pending,
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            children: [
              ExerciseInfoCard(
                muscles: exercise.muscles,
                groupIcon: group?.iconAsset,
                lastTime: WorkoutLabels.lastTime(history.lastTime),
                bestWeightKg: history.bestWeight,
                onInstructions: () => showInstructionsSheet(
                  context,
                  exerciseName: exercise.name,
                  steps: exercise.instructions,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SetsTable(
                exerciseId: exercise.id,
                sets: active.sets,
                previousOf: history.previousSet,
                canRemove: (i) => editor.canRemoveSet(session, exercise.id, i),
                onRepsChanged: (i, reps) => controller.updateSet(
                  exercise.id,
                  i,
                  reps: reps,
                  clearReps: reps == null,
                ),
                onWeightChanged: (i, kg) => controller.updateSet(
                  exercise.id,
                  i,
                  weightKg: kg,
                  clearWeight: kg == null,
                ),
                onToggle: (i) => _toggle(context, ref, i),
                onRemove: (i) => controller.removeSet(exercise.id, i),
                onAddSet: () => controller.addSet(exercise.id),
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
          child: Row(
            children: [
              Expanded(
                child: BeeButton(
                  label: 'Exercício',
                  icon: Icons.add_rounded,
                  variant: BeeButtonVariant.success,
                  onPressed: () => addExerciseToSession(context, ref),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: BeeButton(
                  label: 'Progresso',
                  icon: Icons.show_chart_rounded,
                  onPressed: () =>
                      context.push(AppRoutes.progressOf(exercise.id)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
