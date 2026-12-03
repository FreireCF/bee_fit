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

/// Sequência atual e "hoje cumprido" (spec §4.6), recalculados a cada
/// refeição, sessão finalizada ou cardio registrado. Lê só os últimos
/// [StreakCalculator.windowDays] dias.

@ProviderFor(streakStatus)
final streakStatusProvider = StreakStatusProvider._();

/// Sequência atual e "hoje cumprido" (spec §4.6), recalculados a cada
/// refeição, sessão finalizada ou cardio registrado. Lê só os últimos
/// [StreakCalculator.windowDays] dias.

final class StreakStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<StreakStatus>,
          StreakStatus,
          FutureOr<StreakStatus>
        >
    with $FutureModifier<StreakStatus>, $FutureProvider<StreakStatus> {
  /// Sequência atual e "hoje cumprido" (spec §4.6), recalculados a cada
  /// refeição, sessão finalizada ou cardio registrado. Lê só os últimos
  /// [StreakCalculator.windowDays] dias.
  StreakStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'streakStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$streakStatusHash();

  @$internal
  @override
  $FutureProviderElement<StreakStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<StreakStatus> create(Ref ref) {
    return streakStatus(ref);
  }
}

String _$streakStatusHash() => r'8c37811724abaa57dccde8427684f844cce97002';

/// Sequência atual, em dias.

@ProviderFor(currentStreak)
final currentStreakProvider = CurrentStreakProvider._();

/// Sequência atual, em dias.

final class CurrentStreakProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Sequência atual, em dias.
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

String _$currentStreakHash() => r'094fbb08bae65e74e1e8ca8c7098b9c013816c79';
