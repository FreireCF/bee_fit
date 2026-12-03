// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streak_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(streakCalculator)
final streakCalculatorProvider = StreakCalculatorProvider._();

final class StreakCalculatorProvider
    extends
        $FunctionalProvider<
          StreakCalculator,
          StreakCalculator,
          StreakCalculator
        >
    with $Provider<StreakCalculator> {
  StreakCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streakCalculatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streakCalculatorHash();

  @$internal
  @override
  $ProviderElement<StreakCalculator> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StreakCalculator create(Ref ref) {
    return streakCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StreakCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StreakCalculator>(value),
    );
  }
}

String _$streakCalculatorHash() => r'1b44fe0a1e7827cb2f16ac508b101d31b98554e9';

/// Sequência atual (spec §4.6), recalculada a cada refeição, sessão
/// finalizada ou cardio registrado. Lê só os últimos
/// [StreakCalculator.windowDays] dias.

@ProviderFor(currentStreak)
final currentStreakProvider = CurrentStreakProvider._();

/// Sequência atual (spec §4.6), recalculada a cada refeição, sessão
/// finalizada ou cardio registrado. Lê só os últimos
/// [StreakCalculator.windowDays] dias.

final class CurrentStreakProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Sequência atual (spec §4.6), recalculada a cada refeição, sessão
  /// finalizada ou cardio registrado. Lê só os últimos
  /// [StreakCalculator.windowDays] dias.
  CurrentStreakProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentStreakProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentStreakHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return currentStreak(ref);
  }
}

String _$currentStreakHash() => r'8edb724e0b26257dfb32bc4b8bdda92657727358';
