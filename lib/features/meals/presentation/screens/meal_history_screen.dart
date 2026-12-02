import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/meal.dart';
import '../providers/meal_providers.dart';
import '../widgets/meal_card.dart';
import '../widgets/week_strip.dart';

/// T07: histórico de refeições por dia, com a faixa da semana (spec §4.2).
/// Raiz da aba Refeições.
class MealHistoryScreen extends ConsumerStatefulWidget {
  const MealHistoryScreen({super.key});

  @override
  ConsumerState<MealHistoryScreen> createState() => _MealHistoryScreenState();
}

class _MealHistoryScreenState extends ConsumerState<MealHistoryScreen> {
  DateTime? _selected;

  DateTime get _today => AppDates.startOfDay(ref.read(clockProvider)());

  /// Troca de semana mantendo o dia da semana (sem passar de hoje).
  void _shiftWeek(int weeks) {
    final today = _today;
    var day = AppDates.addDays(_selected ?? today, 7 * weeks);
    if (day.isAfter(today)) day = today;
    setState(() => _selected = day);
  }

  @override
  Widget build(BuildContext context) {
    final today = AppDates.startOfDay(ref.watch(clockProvider)());
    final selected = _selected ?? today;
    final weekStart = AppDates.startOfWeek(selected);
    final isCurrentWeek = AppDates.isSameDay(
      weekStart,
      AppDates.startOfWeek(today),
    );
    final activity = ref.watch(weekActivityProvider(weekStart));
    final meals = ref.watch(mealsOfDayProvider(selected));

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                children: [
                  const BeeScreenTitle(
                    title: 'Refeições',
                    subtitle: 'Histórico de refeições',
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  WeekStrip(
                    weekStart: weekStart,
                    selectedDay: selected,
                    today: today,
                    activeDays: activity.value ?? const {},
                    onSelectDay: (d) => setState(() => _selected = d),
                    onPreviousWeek: () => _shiftWeek(-1),
                    onNextWeek: isCurrentWeek ? null : () => _shiftWeek(1),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  BeeSectionHeader(
                    title: AppDates.isSameDay(selected, today)
                        ? 'Refeições de hoje'
                        : 'Refeições de ${Formatters.date(selected)}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ...meals.when(
                    loading: () => const [
                      Padding(
                        padding: EdgeInsets.all(AppSpacing.xxl),
                        child: BeeLoading(),
                      ),
                    ],
                    error: (error, _) => [
                      BeeErrorState(
                        message: errorMessageOf(error),
                        onRetry: () =>
                            ref.invalidate(mealsOfDayProvider(selected)),
                      ),
                    ],
                    data: (list) => list.isEmpty
                        ? [
                            BeeEmptyState(
                              icon: Icons.restaurant_rounded,
                              title: 'Nenhuma refeição registrada neste dia',
                              actionLabel: 'Registrar refeição',
                              onAction: () => _newMeal(selected),
                            ),
                          ]
                        : [for (final meal in list) _card(meal)],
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
                label: 'Registrar refeição',
                icon: Icons.add_rounded,
                onPressed: () => _newMeal(selected),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(Meal meal) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
    child: MealCard(
      meal: meal,
      onEdit: () => context.push(AppRoutes.editMeal(meal.id)),
    ),
  );

  void _newMeal(DateTime day) => context.push(AppRoutes.newMealWith(date: day));
}
