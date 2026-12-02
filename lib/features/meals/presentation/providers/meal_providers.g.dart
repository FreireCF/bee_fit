// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mealTypeResolver)
final mealTypeResolverProvider = MealTypeResolverProvider._();

final class MealTypeResolverProvider
    extends
        $FunctionalProvider<
          MealTypeResolver,
          MealTypeResolver,
          MealTypeResolver
        >
    with $Provider<MealTypeResolver> {
  MealTypeResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealTypeResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealTypeResolverHash();

  @$internal
  @override
  $ProviderElement<MealTypeResolver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MealTypeResolver create(Ref ref) {
    return mealTypeResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MealTypeResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MealTypeResolver>(value),
    );
  }
}

String _$mealTypeResolverHash() => r'd80b4f1ec671753b5f3efa27371abd7c0d1c18ef';

@ProviderFor(mealItemScaler)
final mealItemScalerProvider = MealItemScalerProvider._();

final class MealItemScalerProvider
    extends $FunctionalProvider<MealItemScaler, MealItemScaler, MealItemScaler>
    with $Provider<MealItemScaler> {
  MealItemScalerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealItemScalerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealItemScalerHash();

  @$internal
  @override
  $ProviderElement<MealItemScaler> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MealItemScaler create(Ref ref) {
    return mealItemScaler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MealItemScaler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MealItemScaler>(value),
    );
  }
}

String _$mealItemScalerHash() => r'82dd15ac5e75fa407dcbf76d101b08620674a2d9';

@ProviderFor(mealSourceResolver)
final mealSourceResolverProvider = MealSourceResolverProvider._();

final class MealSourceResolverProvider
    extends
        $FunctionalProvider<
          MealSourceResolver,
          MealSourceResolver,
          MealSourceResolver
        >
    with $Provider<MealSourceResolver> {
  MealSourceResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealSourceResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealSourceResolverHash();

  @$internal
  @override
  $ProviderElement<MealSourceResolver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MealSourceResolver create(Ref ref) {
    return mealSourceResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MealSourceResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MealSourceResolver>(value),
    );
  }
}

String _$mealSourceResolverHash() =>
    r'bc9c87cbe8b8b3f6a34c4e3e40e1e9b4b238961b';

/// Refeições do usuário logado com `dataHora` em [start, end).

@ProviderFor(mealsBetween)
final mealsBetweenProvider = MealsBetweenFamily._();

/// Refeições do usuário logado com `dataHora` em [start, end).

final class MealsBetweenProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Meal>>,
          List<Meal>,
          Stream<List<Meal>>
        >
    with $FutureModifier<List<Meal>>, $StreamProvider<List<Meal>> {
  /// Refeições do usuário logado com `dataHora` em [start, end).
  MealsBetweenProvider._({
    required MealsBetweenFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'mealsBetweenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mealsBetweenHash();

  @override
  String toString() {
    return r'mealsBetweenProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<Meal>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Meal>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return mealsBetween(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is MealsBetweenProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mealsBetweenHash() => r'4854edb66faef6606eb38ce5263435a29383ab8c';

/// Refeições do usuário logado com `dataHora` em [start, end).

final class MealsBetweenFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Meal>>, (DateTime, DateTime)> {
  MealsBetweenFamily._()
    : super(
        retry: null,
        name: r'mealsBetweenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Refeições do usuário logado com `dataHora` em [start, end).

  MealsBetweenProvider call(DateTime start, DateTime end) =>
      MealsBetweenProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'mealsBetweenProvider';
}

/// Refeições do dia de [day], em ordem de horário (T07).

@ProviderFor(mealsOfDay)
final mealsOfDayProvider = MealsOfDayFamily._();

/// Refeições do dia de [day], em ordem de horário (T07).

final class MealsOfDayProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Meal>>,
          List<Meal>,
          Stream<List<Meal>>
        >
    with $FutureModifier<List<Meal>>, $StreamProvider<List<Meal>> {
  /// Refeições do dia de [day], em ordem de horário (T07).
  MealsOfDayProvider._({
    required MealsOfDayFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'mealsOfDayProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mealsOfDayHash();

  @override
  String toString() {
    return r'mealsOfDayProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Meal>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Meal>> create(Ref ref) {
    final argument = this.argument as DateTime;
    return mealsOfDay(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MealsOfDayProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mealsOfDayHash() => r'b94b04e0cd76bbeb79b3aff623fa10a8db042f06';

/// Refeições do dia de [day], em ordem de horário (T07).

final class MealsOfDayFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Meal>>, DateTime> {
  MealsOfDayFamily._()
    : super(
        retry: null,
        name: r'mealsOfDayProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Refeições do dia de [day], em ordem de horário (T07).

  MealsOfDayProvider call(DateTime day) =>
      MealsOfDayProvider._(argument: day, from: this);

  @override
  String toString() => r'mealsOfDayProvider';
}

/// Refeição pelo id (T09), ou `null` se foi apagada.

@ProviderFor(meal)
final mealProvider = MealFamily._();

/// Refeição pelo id (T09), ou `null` se foi apagada.

final class MealProvider
    extends $FunctionalProvider<AsyncValue<Meal?>, Meal?, Stream<Meal?>>
    with $FutureModifier<Meal?>, $StreamProvider<Meal?> {
  /// Refeição pelo id (T09), ou `null` se foi apagada.
  MealProvider._({
    required MealFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mealProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mealHash();

  @override
  String toString() {
    return r'mealProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Meal?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Meal?> create(Ref ref) {
    final argument = this.argument as String;
    return meal(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MealProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mealHash() => r'3ead77a6cb3357c49fac1d3e331ea5f8d5365220';

/// Refeição pelo id (T09), ou `null` se foi apagada.

final class MealFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Meal?>, String> {
  MealFamily._()
    : super(
        retry: null,
        name: r'mealProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Refeição pelo id (T09), ou `null` se foi apagada.

  MealProvider call(String id) => MealProvider._(argument: id, from: this);

  @override
  String toString() => r'mealProvider';
}

/// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
/// cardio (faixa da semana da T07). A sessão conta no dia em que começou.

@ProviderFor(weekActivity)
final weekActivityProvider = WeekActivityFamily._();

/// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
/// cardio (faixa da semana da T07). A sessão conta no dia em que começou.

final class WeekActivityProvider
    extends
        $FunctionalProvider<
          AsyncValue<Set<DateTime>>,
          Set<DateTime>,
          FutureOr<Set<DateTime>>
        >
    with $FutureModifier<Set<DateTime>>, $FutureProvider<Set<DateTime>> {
  /// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
  /// cardio (faixa da semana da T07). A sessão conta no dia em que começou.
  WeekActivityProvider._({
    required WeekActivityFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'weekActivityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weekActivityHash();

  @override
  String toString() {
    return r'weekActivityProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Set<DateTime>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Set<DateTime>> create(Ref ref) {
    final argument = this.argument as DateTime;
    return weekActivity(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WeekActivityProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weekActivityHash() => r'dc54edb6a6b70ef6285585a5a5cfa6aa760fb34d';

/// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
/// cardio (faixa da semana da T07). A sessão conta no dia em que começou.

final class WeekActivityFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Set<DateTime>>, DateTime> {
  WeekActivityFamily._()
    : super(
        retry: null,
        name: r'weekActivityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Dias da semana de [weekStart] com ≥ 1 refeição, sessão finalizada ou
  /// cardio (faixa da semana da T07). A sessão conta no dia em que começou.

  WeekActivityProvider call(DateTime weekStart) =>
      WeekActivityProvider._(argument: weekStart, from: this);

  @override
  String toString() => r'weekActivityProvider';
}
