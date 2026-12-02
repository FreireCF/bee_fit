// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cardio_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cardioCalorieCalculator)
final cardioCalorieCalculatorProvider = CardioCalorieCalculatorProvider._();

final class CardioCalorieCalculatorProvider
    extends
        $FunctionalProvider<
          CardioCalorieCalculator,
          CardioCalorieCalculator,
          CardioCalorieCalculator
        >
    with $Provider<CardioCalorieCalculator> {
  CardioCalorieCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardioCalorieCalculatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardioCalorieCalculatorHash();

  @$internal
  @override
  $ProviderElement<CardioCalorieCalculator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CardioCalorieCalculator create(Ref ref) {
    return cardioCalorieCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CardioCalorieCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CardioCalorieCalculator>(value),
    );
  }
}

String _$cardioCalorieCalculatorHash() =>
    r'e5a4e2cfd4dbad65c7d7b6036e5c32ed4ef8a943';

/// Salva o cardio da T17 (spec §4.4). O estado indica o andamento.

@ProviderFor(CardioFormController)
final cardioFormControllerProvider = CardioFormControllerProvider._();

/// Salva o cardio da T17 (spec §4.4). O estado indica o andamento.
final class CardioFormControllerProvider
    extends $AsyncNotifierProvider<CardioFormController, void> {
  /// Salva o cardio da T17 (spec §4.4). O estado indica o andamento.
  CardioFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardioFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardioFormControllerHash();

  @$internal
  @override
  CardioFormController create() => CardioFormController();
}

String _$cardioFormControllerHash() =>
    r'7455c054c9546dfdc0a0a5dd1cae0c6d525a247b';

/// Salva o cardio da T17 (spec §4.4). O estado indica o andamento.

abstract class _$CardioFormController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
