import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/clock.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../meals/domain/meal_item.dart';
import '../../../meals/presentation/providers/meal_providers.dart';
import '../../../profile/domain/macro_goal_calculator.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../../workout/domain/cardio_entry.dart';
import '../../../workout/domain/workout_session.dart';
import '../../../workout/presentation/providers/cardio_providers.dart';
import '../../../workout/presentation/providers/progress_providers.dart';

part 'home_providers.g.dart';

/// Kcal e macros consumidos hoje (card Calorias diárias da T06).
@riverpod
Future<NutritionTotals> todayTotals(Ref ref) async {
  final today = AppDates.startOfDay(ref.watch(clockProvider)());
  final meals = await ref.watch(mealsOfDayProvider(today).future);
  return meals.fold<NutritionTotals>(
    const NutritionTotals(),
    (sum, m) => sum + m.totals,
  );
}

/// Metas do dia: kcal efetiva e macros (spec §4.1).
class DailyGoals {
  const DailyGoals({required this.kcal, required this.macros});

  final int kcal;
  final MacroGoals macros;
}

/// Metas do usuário logado; `null` sem perfil.
@riverpod
Future<DailyGoals?> dailyGoals(Ref ref) async {
  final profile = await ref.watch(userProfileProvider.future);
  if (profile == null) return null;
  final kcal = profile.effectiveCalorieGoal;
  return DailyGoals(
    kcal: kcal,
    macros: ref
        .watch(macroGoalCalculatorProvider)
        .calculate(
          effectiveCalorieGoal: kcal,
          weightKg: profile.weightKg,
          goal: profile.goal,
        ),
  );
}

/// Treino exibido no card Exercícios da T06.
sealed class TodayWorkout {
  const TodayWorkout();

  /// Quando começou (o treino conta no dia em que começou).
  DateTime get startedAt;
}

final class TodayStrength extends TodayWorkout {
  const TodayStrength(this.session);

  final WorkoutSession session;

  @override
  DateTime get startedAt => session.startedAt;
}

final class TodayCardio extends TodayWorkout {
  const TodayCardio(this.entry);

  final CardioEntry entry;

  @override
  DateTime get startedAt => entry.dateTime;
}

/// O treino mais recente de hoje (musculação finalizada ou cardio), ou
/// `null` se ainda não houve treino hoje (spec §4.7).
@riverpod
Future<TodayWorkout?> todayWorkout(Ref ref) async {
  final today = AppDates.startOfDay(ref.watch(clockProvider)());
  final tomorrow = AppDates.addDays(today, 1);
  final cardio = ref.watch(cardioBetweenProvider(today, tomorrow).future);
  final sessions = ref.watch(finishedSessionsProvider.future);

  final candidates = <TodayWorkout>[
    for (final c in await cardio) TodayCardio(c),
    for (final s in await sessions)
      if (AppDates.isSameDay(s.startedAt, today)) TodayStrength(s),
  ];
  if (candidates.isEmpty) return null;
  return candidates.reduce((a, b) => b.startedAt.isAfter(a.startedAt) ? b : a);
}
