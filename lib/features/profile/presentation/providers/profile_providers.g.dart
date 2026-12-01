// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(calorieGoalCalculator)
final calorieGoalCalculatorProvider = CalorieGoalCalculatorProvider._();

final class CalorieGoalCalculatorProvider
    extends
        $FunctionalProvider<
          CalorieGoalCalculator,
          CalorieGoalCalculator,
          CalorieGoalCalculator
        >
    with $Provider<CalorieGoalCalculator> {
  CalorieGoalCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calorieGoalCalculatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calorieGoalCalculatorHash();

  @$internal
  @override
  $ProviderElement<CalorieGoalCalculator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalorieGoalCalculator create(Ref ref) {
    return calorieGoalCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalorieGoalCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalorieGoalCalculator>(value),
    );
  }
}

String _$calorieGoalCalculatorHash() =>
    r'fdff5739a62c545b4bf0c7b4b333c28721b2e5f5';

@ProviderFor(macroGoalCalculator)
final macroGoalCalculatorProvider = MacroGoalCalculatorProvider._();

final class MacroGoalCalculatorProvider
    extends
        $FunctionalProvider<
          MacroGoalCalculator,
          MacroGoalCalculator,
          MacroGoalCalculator
        >
    with $Provider<MacroGoalCalculator> {
  MacroGoalCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'macroGoalCalculatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$macroGoalCalculatorHash();

  @$internal
  @override
  $ProviderElement<MacroGoalCalculator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MacroGoalCalculator create(Ref ref) {
    return macroGoalCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MacroGoalCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MacroGoalCalculator>(value),
    );
  }
}

String _$macroGoalCalculatorHash() =>
    r'09c190796126604e01ec31d2507472339e5f151e';

/// Perfil do usuário logado; `null` sem login ou sem documento de perfil.
///
/// Só é refeito quando o uid muda, então sair e entrar com outra conta
/// nunca mostra o perfil anterior (spec §9).

@ProviderFor(userProfile)
final userProfileProvider = UserProfileProvider._();

/// Perfil do usuário logado; `null` sem login ou sem documento de perfil.
///
/// Só é refeito quando o uid muda, então sair e entrar com outra conta
/// nunca mostra o perfil anterior (spec §9).

final class UserProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserProfile?>,
          UserProfile?,
          Stream<UserProfile?>
        >
    with $FutureModifier<UserProfile?>, $StreamProvider<UserProfile?> {
  /// Perfil do usuário logado; `null` sem login ou sem documento de perfil.
  ///
  /// Só é refeito quando o uid muda, então sair e entrar com outra conta
  /// nunca mostra o perfil anterior (spec §9).
  UserProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userProfileHash();

  @$internal
  @override
  $StreamProviderElement<UserProfile?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<UserProfile?> create(Ref ref) {
    return userProfile(ref);
  }
}

String _$userProfileHash() => r'55b7deb2278930245dcb1f55534a43127c7e03a8';
