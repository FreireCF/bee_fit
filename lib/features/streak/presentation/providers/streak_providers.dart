import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/clock.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../meals/presentation/providers/meal_providers.dart';
import '../../../workout/presentation/providers/cardio_providers.dart';
import '../../../workout/presentation/providers/progress_providers.dart';
import '../../domain/streak_calculator.dart';

part 'streak_providers.g.dart';

@Riverpod(keepAlive: true)
StreakCalculator streakCalculator(Ref ref) => const StreakCalculator();

/// Sequência atual e "hoje cumprido" (spec §4.6), recalculados a cada
/// refeição, sessão finalizada ou cardio registrado. Lê só os últimos
/// [StreakCalculator.windowDays] dias.
@riverpod
Future<StreakStatus> streakStatus(Ref ref) async {
  final now = ref.watch(clockProvider)();
  final end = AppDates.addDays(AppDates.startOfDay(now), 1);
  final start = AppDates.addDays(end, -(StreakCalculator.windowDays + 1));

  final meals = ref.watch(mealsBetweenProvider(start, end).future);
  final cardio = ref.watch(cardioBetweenProvider(start, end).future);
  final sessions = ref.watch(finishedSessionsProvider.future);

  final times = [
    for (final m in await meals) m.dateTime,
    for (final c in await cardio) c.dateTime,
    // A sessão conta no dia em que começou (como na faixa da semana).
    for (final s in await sessions)
      if (!s.startedAt.isBefore(start)) s.startedAt,
  ];
  return ref.watch(streakCalculatorProvider).status(times, now);
}

/// Sequência atual, em dias.
@riverpod
Future<int> currentStreak(Ref ref) async =>
    (await ref.watch(streakStatusProvider.future)).days;

/// "Tentar novamente": refaz as leituras de que a sequência depende.
void retryCurrentStreak(WidgetRef ref) {
  ref
    ..invalidate(mealsBetweenProvider)
    ..invalidate(cardioBetweenProvider)
    ..invalidate(finishedSessionsProvider)
    ..invalidate(streakStatusProvider);
}
