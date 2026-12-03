import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/formatters.dart';
import '../../../meals/presentation/providers/meal_providers.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../../streak/presentation/providers/streak_providers.dart';
import '../../../workout/domain/active_session.dart';
import '../../../workout/domain/catalog.dart';
import '../../../workout/presentation/providers/cardio_providers.dart';
import '../../../workout/presentation/providers/progress_providers.dart';
import '../../../workout/presentation/providers/workout_providers.dart';
import '../../../workout/presentation/workout_labels.dart';
import '../providers/home_providers.dart';
import '../widgets/calories_card.dart';
import '../widgets/today_workout_card.dart';

/// T06: Início (spec §4.7). Raiz da aba Início.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streak = ref.watch(currentStreakProvider).value;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            BeeScreenTitle(
              title: 'BeeFit',
              trailing: streak == null ? null : BeeStreakBadge(days: streak),
            ),
            const SizedBox(height: AppSpacing.xxl),
            const _CaloriesSection(),
            const SizedBox(height: AppSpacing.xl),
            const _WorkoutSection(),
          ],
        ),
      ),
    );
  }
}

class _CaloriesSection extends ConsumerWidget {
  const _CaloriesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(dailyGoalsProvider);
    final totals = ref.watch(todayTotalsProvider);

    return switch ((goals, totals)) {
      (AsyncValue(:final error?), _) ||
      (_, AsyncValue(:final error?)) => BeeCard(
        child: BeeErrorState(
          message: errorMessageOf(error),
          onRetry: () {
            ref.invalidate(userProfileProvider);
            ref.invalidate(mealsOfDayProvider);
          },
        ),
      ),
      (AsyncValue(value: final g?), AsyncValue(value: final t?)) =>
        CaloriesCard(
          consumedKcal: t.kcal,
          goalKcal: g.kcal,
          protein: (t.protein, g.macros.proteinG),
          carbs: (t.carbs, g.macros.carbsG),
          fat: (t.fat, g.macros.fatG),
          onAddMeal: () => context.push(AppRoutes.newMeal),
        ),
      _ => const BeeCard(child: BeeLoading()),
    };
  }
}

class _WorkoutSection extends ConsumerWidget {
  const _WorkoutSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeSessionProvider);
    final today = ref.watch(todayWorkoutProvider);
    final catalog = ref.watch(catalogProvider);

    return switch ((active, today, catalog)) {
      (AsyncValue(:final error?), _, _) ||
      (_, AsyncValue(:final error?), _) ||
      (_, _, AsyncValue(:final error?)) => BeeCard(
        child: BeeErrorState(
          message: errorMessageOf(error),
          onRetry: () {
            ref.invalidate(activeSessionProvider);
            ref.invalidate(finishedSessionsProvider);
            ref.invalidate(cardioBetweenProvider);
            ref.invalidate(catalogProvider);
          },
        ),
      ),
      (
        AsyncData(value: final a),
        AsyncData(value: final t),
        AsyncValue(value: final c?),
      ) =>
        _card(context, ref, a, t, c),
      _ => const BeeCard(child: BeeLoading()),
    };
  }

  Widget _card(
    BuildContext context,
    WidgetRef ref,
    ActiveSession? active,
    TodayWorkout? today,
    Catalog catalog,
  ) {
    final editor = ref.read(activeSessionEditorProvider);
    // Troca para a aba Treinos (ou para a sessão ativa), sem empilhar na
    // Home (spec §5.4).
    void goToWorkouts() =>
        context.go(active == null ? AppRoutes.workouts : AppRoutes.session);

    if (active != null) {
      return TodayWorkoutCard.inProgress(
        title: editor.title(catalog, active.groupIds),
        onContinue: goToWorkouts,
      );
    }
    return switch (today) {
      null => TodayWorkoutCard.empty(onRegister: goToWorkouts),
      TodayStrength(:final session) => TodayWorkoutCard(
        title: editor.title(catalog, session.groupIds),
        kind: 'Musculação',
        icon: Icons.fitness_center_rounded,
        stats: [
          WorkoutStat(
            Icons.timer_outlined,
            Formatters.duration(session.duration),
          ),
          WorkoutStat(
            Icons.stacked_bar_chart_rounded,
            Formatters.kg(session.totalVolume.round()),
          ),
          WorkoutStat(
            Icons.format_list_bulleted_rounded,
            WorkoutLabels.exerciseCount(session.exercises.length),
          ),
        ],
        onRegister: goToWorkouts,
      ),
      TodayCardio(:final entry) => TodayWorkoutCard(
        title: catalog.cardioById(entry.modalityId)?.name ?? entry.modalityId,
        kind: 'Cardio',
        icon: Icons.favorite_border_rounded,
        stats: [
          WorkoutStat(
            Icons.schedule_rounded,
            Formatters.minutes(entry.durationMin),
          ),
          if (entry.distanceKm != null)
            WorkoutStat(
              Icons.straighten_rounded,
              Formatters.km(entry.distanceKm!),
            ),
          WorkoutStat(
            Icons.local_fire_department_rounded,
            Formatters.kcal(entry.estimatedKcal),
          ),
        ],
        onRegister: goToWorkouts,
      ),
    };
  }
}
