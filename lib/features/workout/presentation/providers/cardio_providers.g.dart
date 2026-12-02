// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cardio_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cardio do usuário logado com `dataHora` em [start, end).

@ProviderFor(cardioBetween)
final cardioBetweenProvider = CardioBetweenFamily._();

/// Cardio do usuário logado com `dataHora` em [start, end).

final class CardioBetweenProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CardioEntry>>,
          List<CardioEntry>,
          Stream<List<CardioEntry>>
        >
    with
        $FutureModifier<List<CardioEntry>>,
        $StreamProvider<List<CardioEntry>> {
  /// Cardio do usuário logado com `dataHora` em [start, end).
  CardioBetweenProvider._({
    required CardioBetweenFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'cardioBetweenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cardioBetweenHash();

  @override
  String toString() {
    return r'cardioBetweenProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<CardioEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<CardioEntry>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return cardioBetween(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is CardioBetweenProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cardioBetweenHash() => r'c4867d1a683170bfa5176fffd9f4bb5580670721';

/// Cardio do usuário logado com `dataHora` em [start, end).

final class CardioBetweenFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<CardioEntry>>,
          (DateTime, DateTime)
        > {
  CardioBetweenFamily._()
    : super(
        retry: null,
        name: r'cardioBetweenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Cardio do usuário logado com `dataHora` em [start, end).

  CardioBetweenProvider call(DateTime start, DateTime end) =>
      CardioBetweenProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'cardioBetweenProvider';
}
