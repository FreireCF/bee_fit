import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../../core/utils/formatters.dart';
import '../meal_labels.dart';

/// Faixa da semana do Histórico (T07, spec §4.2): S T Q Q S S D, dias
/// cumpridos preenchidos, dia selecionado em destaque, hoje com contorno e
/// dias futuros desabilitados. As setas trocam de semana.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.weekStart,
    required this.selectedDay,
    required this.today,
    required this.activeDays,
    required this.onSelectDay,
    required this.onPreviousWeek,
    required this.onNextWeek,
  });

  /// Segunda-feira da semana exibida.
  final DateTime weekStart;
  final DateTime selectedDay;
  final DateTime today;

  /// Dias (00:00) com algum registro.
  final Set<DateTime> activeDays;
  final ValueChanged<DateTime> onSelectDay;
  final VoidCallback onPreviousWeek;

  /// `null` na semana atual (seta desabilitada).
  final VoidCallback? onNextWeek;

  @override
  Widget build(BuildContext context) {
    final end = AppDates.addDays(weekStart, 6);
    return BeeCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.lg,
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onPreviousWeek,
                icon: const Icon(
                  Icons.chevron_left_rounded,
                  semanticLabel: 'Semana anterior',
                ),
                color: AppColors.textPrimary,
              ),
              Expanded(
                child: Text(
                  '${Formatters.shortDate(weekStart)} – '
                  '${Formatters.shortDate(end)}',
                  textAlign: TextAlign.center,
                  style: AppTypography.sectionLink.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              IconButton(
                onPressed: onNextWeek,
                icon: const Icon(
                  Icons.chevron_right_rounded,
                  semanticLabel: 'Próxima semana',
                ),
                color: AppColors.textPrimary,
                disabledColor: AppColors.textTertiary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(child: _day(AppDates.addDays(weekStart, i), i)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _day(DateTime day, int index) {
    final future = day.isAfter(today);
    return _WeekDay(
      letter: MealLabels.weekDays[index],
      semanticDay:
          '${MealLabels.weekDayNames[index]}, ${Formatters.longDate(day)}',
      day: day.day,
      active: activeDays.contains(day),
      selected: AppDates.isSameDay(day, selectedDay),
      isToday: AppDates.isSameDay(day, today),
      onTap: future ? null : () => onSelectDay(day),
    );
  }
}

class _WeekDay extends StatelessWidget {
  const _WeekDay({
    required this.letter,
    required this.semanticDay,
    required this.day,
    required this.active,
    required this.selected,
    required this.isToday,
    required this.onTap,
  });

  final String letter;
  final String semanticDay;
  final int day;
  final bool active;
  final bool selected;
  final bool isToday;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final textColor = !enabled
        ? AppColors.textTertiary
        : active
        ? AppColors.onHighlight
        : AppColors.textPrimary;

    return Semantics(
      button: true,
      enabled: enabled,
      selected: selected,
      label: [
        semanticDay,
        if (isToday) 'hoje',
        if (active) 'com registro',
      ].join(', '),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.mdAll,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          decoration: BoxDecoration(
            color: selected ? AppColors.primarySoft : AppColors.transparent,
            borderRadius: AppRadius.mdAll,
          ),
          child: Column(
            children: [
              Text(
                letter,
                style: AppTypography.caption.copyWith(
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Container(
                width: AppSizes.weekDayCircle,
                height: AppSizes.weekDayCircle,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active && enabled
                      ? AppColors.highlight
                      : AppColors.transparent,
                  border: isToday
                      ? Border.all(
                          color: AppColors.primary,
                          width: AppSizes.borderThick,
                        )
                      : null,
                ),
                child: Text(
                  '$day',
                  style: AppTypography.sectionLink.copyWith(color: textColor),
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              // Ícone além da cor: o status não depende só dela.
              SizedBox(
                height: AppSizes.iconXs,
                child: active
                    ? const Icon(
                        Icons.local_fire_department_rounded,
                        size: AppSizes.iconXs,
                        color: AppColors.highlight,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
