import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/app_dates.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../workout/presentation/providers/cardio_providers.dart';
import '../../../workout/presentation/providers/progress_providers.dart';
import '../../data/firestore_meal_repository.dart';
import '../../domain/meal.dart';
import '../../domain/meal_item_scaler.dart';
import '../../domain/meal_source_resolver.dart';
import '../../domain/meal_type_resolver.dart';

part 'meal_providers.g.dart';

@Riverpod(keepAlive: true)
MealTypeResolver mealTypeResolver(Ref ref) => const MealTypeResolver();

@Riverpod(keepAlive: true)
MealItemScaler mealItemScaler(Ref ref) => const MealItemScaler();

@Riverpod(keepAlive: true)
MealSourceResolver mealSourceResolver(Ref ref) => const MealSourceResolver();

/// Refeições do usuário logado com `dataHora` em [start, end).
@riverpod
Stream<List<Meal>> mealsBetween(Ref ref, DateTime start, DateTime end) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(const []);
  return ref.watch(mealRepositoryProvider).watchMealsBetween(uid, start, end);
}

/// Refeições do dia de [day], em ordem de horário (T07).
@riverpod
Stream<List<Meal>> mealsOfDay(Ref ref, DateTime day) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(const []);
  final start = AppDates.startOfDay(day);
  return ref
      .watch(mealRepositoryProvider)
      .watchMealsBetween(uid, start, AppDates.addDays(start, 1));
}

/// Refeição pelo id (T09), ou `null` se foi apagada.
@riverpod
Stream<Meal?> meal(Ref ref, String id) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(mealRepositoryProvider).watchMeal(uid, id);
}

/// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
/// cardio (faixa da semana da T07). A sessão conta no dia em que começou.
@riverpod
Future<Set<DateTime>> weekActivity(Ref ref, DateTime weekStart) async {
  final start = AppDates.startOfDay(weekStart);
  final end = AppDates.addDays(start, 7);
  final meals = ref.watch(mealsBetweenProvider(start, end).future);
  final cardio = ref.watch(cardioBetweenProvider(start, end).future);
  final sessions = ref.watch(finishedSessionsProvider.future);

  bool inWeek(DateTime d) => !d.isBefore(start) && d.isBefore(end);
  return {
    for (final m in await meals) AppDates.startOfDay(m.dateTime),
    for (final c in await cardio) AppDates.startOfDay(c.dateTime),
    for (final s in await sessions)
      if (inWeek(s.startedAt)) AppDates.startOfDay(s.startedAt),
  };
}
