// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Kcal e macros consumidos hoje (card Calorias diárias da T06).

@ProviderFor(todayTotals)
final todayTotalsProvider = TodayTotalsProvider._();

/// Kcal e macros consumidos hoje (card Calorias diárias da T06).

final class TodayTotalsProvider
    extends
        $FunctionalProvider<
          AsyncValue<NutritionTotals>,
          NutritionTotals,
          FutureOr<NutritionTotals>
        >
    with $FutureModifier<NutritionTotals>, $FutureProvider<NutritionTotals> {
  /// Kcal e macros consumidos hoje (card Calorias diárias da T06).
  TodayTotalsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayTotalsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayTotalsHash();

  @$internal
  @override
  $FutureProviderElement<NutritionTotals> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NutritionTotals> create(Ref ref) {
    return todayTotals(ref);
  }
}

String _$todayTotalsHash() => r'36fd2d1d9ca837a21d762f8f34532241bc4e3b4a';

/// Metas do usuário logado; `null` sem perfil.

@ProviderFor(dailyGoals)
final dailyGoalsProvider = DailyGoalsProvider._();

/// Metas do usuário logado; `null` sem perfil.

final class DailyGoalsProvider
    extends
        $FunctionalProvider<
          AsyncValue<DailyGoals?>,
          DailyGoals?,
          FutureOr<DailyGoals?>
        >
    with $FutureModifier<DailyGoals?>, $FutureProvider<DailyGoals?> {
  /// Metas do usuário logado; `null` sem perfil.
  DailyGoalsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dailyGoalsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dailyGoalsHash();

  @$internal
  @override
  $FutureProviderElement<DailyGoals?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DailyGoals?> create(Ref ref) {
    return dailyGoals(ref);
  }
}

String _$dailyGoalsHash() => r'b4cfe9c1b5ba49c3baf4bd8324c87729667dd13c';

/// O treino mais recente de hoje (musculação finalizada ou cardio), ou
/// `null` se ainda não houve treino hoje (spec §4.7).

@ProviderFor(todayWorkout)
final todayWorkoutProvider = TodayWorkoutProvider._();

/// O treino mais recente de hoje (musculação finalizada ou cardio), ou
/// `null` se ainda não houve treino hoje (spec §4.7).

final class TodayWorkoutProvider
    extends
        $FunctionalProvider<
          AsyncValue<TodayWorkout?>,
          TodayWorkout?,
          FutureOr<TodayWorkout?>
        >
    with $FutureModifier<TodayWorkout?>, $FutureProvider<TodayWorkout?> {
  /// O treino mais recente de hoje (musculação finalizada ou cardio), ou
  /// `null` se ainda não houve treino hoje (spec §4.7).
  TodayWorkoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayWorkoutProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayWorkoutHash();

  @$internal
  @override
  $FutureProviderElement<TodayWorkout?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TodayWorkout?> create(Ref ref) {
    return todayWorkout(ref);
  }
}

String _$todayWorkoutHash() => r'60608fc945d7bd8c079553c6e258e4e6c339c75c';
