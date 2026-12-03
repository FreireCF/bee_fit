import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../streak/presentation/providers/streak_providers.dart';
import '../../domain/active_session.dart';
import '../../domain/catalog.dart';
import '../providers/active_session_controller.dart';
import '../providers/workout_providers.dart';
import '../widgets/active_session_banner.dart';
import '../widgets/muscle_group_card.dart';
import '../widgets/wide_group_card.dart';
import '../workout_labels.dart';

/// T12: seleção dos grupos musculares (spec §4.3). Raiz da aba Treinos.
///
/// Com treino em andamento, mostra o banner, o botão vira "Continuar
/// treino" e não é possível escolher outros grupos.
class WorkoutSelectScreen extends ConsumerStatefulWidget {
  const WorkoutSelectScreen({super.key});

  @override
  ConsumerState<WorkoutSelectScreen> createState() =>
      _WorkoutSelectScreenState();
}

class _WorkoutSelectScreenState extends ConsumerState<WorkoutSelectScreen> {
  final Set<String> _selected = {};

  void _toggle(String groupId) => setState(() {
    if (!_selected.remove(groupId)) _selected.add(groupId);
  });

  Future<void> _start() async {
    await ref.read(activeSessionControllerProvider.notifier).start({
      ..._selected,
    });
    if (!mounted || ref.read(activeSessionControllerProvider).hasError) return;
    setState(_selected.clear);
    context.push(AppRoutes.session);
  }

  @override
  Widget build(BuildContext context) {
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
    final active = ref.watch(activeSessionProvider);

    return Scaffold(
      body: SafeArea(
        child: switch ((catalog, active)) {
          (AsyncValue(:final error?), _) ||
          (_, AsyncValue(:final error?)) => BeeErrorState(
            message: errorMessageOf(error),
            onRetry: () {
              ref.invalidate(catalogProvider);
              ref.invalidate(activeSessionProvider);
            },
          ),
          (AsyncValue(value: final c?), AsyncData(:final value)) => _Content(
            catalog: c,
            active: value,
            selected: _selected,
            onToggle: _toggle,
            onStart: _start,
          ),
          _ => const BeeLoading(),
        },
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({
    required this.catalog,
    required this.active,
    required this.selected,
    required this.onToggle,
    required this.onStart,
  });

  final Catalog catalog;
  final ActiveSession? active;
  final Set<String> selected;
  final ValueChanged<String> onToggle;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = active;
    final starting = ref.watch(activeSessionControllerProvider).isLoading;
    final columns = MediaQuery.sizeOf(context).width >= 600 ? 3 : 2;
    final streak = ref.watch(currentStreakProvider).value;

    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                  AppSpacing.xl,
                ),
                sliver: SliverList.list(
                  children: [
                    BeeScreenTitle(
                      title: 'Treinos',
                      subtitle: 'Escolha os grupos musculares de hoje',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (streak != null) ...[
                            BeeStreakBadge(days: streak),
                            const SizedBox(width: AppSpacing.sm),
                          ],
                          BeeIconButton(
                            icon: Icons.show_chart_rounded,
                            semanticLabel: 'Progresso',
                            onPressed: () =>
                                context.push(AppRoutes.progressOf()),
                          ),
                        ],
                      ),
                    ),
                    if (session != null) ...[
                      const SizedBox(height: AppSpacing.xl),
                      ActiveSessionBanner(
                        title: ref
                            .read(activeSessionEditorProvider)
                            .title(catalog, session.groupIds),
                        onContinue: () => context.push(AppRoutes.session),
                      ),
                    ],
                  ],
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding,
                ),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: AppSpacing.lg,
                    crossAxisSpacing: AppSpacing.lg,
                    mainAxisExtent: MediaQuery.textScalerOf(context)
                        .scale(AppSizes.groupCardHeight),
                  ),
                  delegate: SliverChildListDelegate([
                    for (final group in catalog.sortedGroups)
                      MuscleGroupCard(
                        title: group.name,
                        subtitle: WorkoutLabels.exerciseCount(
                          catalog.exercisesOf(group.id).length,
                        ),
                        iconAsset: group.iconAsset,
                        selected:
                            session?.groupIds.contains(group.id) ??
                            selected.contains(group.id),
                        onTap: session == null
                            ? () => onToggle(group.id)
                            : null,
                      ),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                sliver: SliverToBoxAdapter(
                  child: WideGroupCard(
                    title: 'Cardio',
                    subtitle: WorkoutLabels.modalityCount(
                      catalog.cardio.length,
                    ),
                    icon: Icons.favorite_border_rounded,
                    onTap: () => context.push(AppRoutes.cardio),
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
          child: session != null
              ? BeeButton(
                  label: 'Continuar treino',
                  icon: Icons.fitness_center_rounded,
                  onPressed: () => context.push(AppRoutes.session),
                )
              : BeeButton(
                  label: 'Iniciar treino',
                  icon: Icons.fitness_center_rounded,
                  loading: starting,
                  onPressed: selected.isEmpty ? null : onStart,
                ),
        ),
      ],
    );
  }
}
