// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(exerciseProgressCalculator)
final exerciseProgressCalculatorProvider =
    ExerciseProgressCalculatorProvider._();

final class ExerciseProgressCalculatorProvider
    extends
        $FunctionalProvider<
          ExerciseProgressCalculator,
          ExerciseProgressCalculator,
          ExerciseProgressCalculator
        >
    with $Provider<ExerciseProgressCalculator> {
  ExerciseProgressCalculatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exerciseProgressCalculatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exerciseProgressCalculatorHash();

  @$internal
  @override
  $ProviderElement<ExerciseProgressCalculator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExerciseProgressCalculator create(Ref ref) {
    return exerciseProgressCalculator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExerciseProgressCalculator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExerciseProgressCalculator>(value),
    );
  }
}

String _$exerciseProgressCalculatorHash() =>
    r'bfeefa696ff16a9f53f787e71420cef0d6c743df';

/// Sessões finalizadas do usuário logado, mais recente primeiro.

@ProviderFor(finishedSessions)
final finishedSessionsProvider = FinishedSessionsProvider._();

/// Sessões finalizadas do usuário logado, mais recente primeiro.

final class FinishedSessionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WorkoutSession>>,
          List<WorkoutSession>,
          Stream<List<WorkoutSession>>
        >
    with
        $FutureModifier<List<WorkoutSession>>,
        $StreamProvider<List<WorkoutSession>> {
  /// Sessões finalizadas do usuário logado, mais recente primeiro.
  FinishedSessionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'finishedSessionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$finishedSessionsHash();

  @$internal
  @override
  $StreamProviderElement<List<WorkoutSession>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<WorkoutSession>> create(Ref ref) {
    return finishedSessions(ref);
  }
}

String _$finishedSessionsHash() => r'7ad6440c6ba8345182dea45221e4d42fca88cbb1';

/// Exercícios com ≥ 1 sessão finalizada; o primeiro é o treinado mais
/// recentemente (seletor da T18).

@ProviderFor(trainedExercises)
final trainedExercisesProvider = TrainedExercisesProvider._();

/// Exercícios com ≥ 1 sessão finalizada; o primeiro é o treinado mais
/// recentemente (seletor da T18).

final class TrainedExercisesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  /// Exercícios com ≥ 1 sessão finalizada; o primeiro é o treinado mais
  /// recentemente (seletor da T18).
  TrainedExercisesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trainedExercisesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trainedExercisesHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return trainedExercises(ref);
  }
}

String _$trainedExercisesHash() => r'4d6943727ca543cb764b6567a966f8c3cadf6e60';

@ProviderFor(exerciseProgress)
final exerciseProgressProvider = ExerciseProgressFamily._();

final class ExerciseProgressProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExerciseProgress>,
          ExerciseProgress,
          FutureOr<ExerciseProgress>
        >
    with $FutureModifier<ExerciseProgress>, $FutureProvider<ExerciseProgress> {
  ExerciseProgressProvider._({
    required ExerciseProgressFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'exerciseProgressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$exerciseProgressHash();

  @override
  String toString() {
    return r'exerciseProgressProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ExerciseProgress> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ExerciseProgress> create(Ref ref) {
    final argument = this.argument as String;
    return exerciseProgress(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExerciseProgressProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$exerciseProgressHash() => r'147ef26cedf9a1d549abbceeee177a681742a462';

final class ExerciseProgressFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ExerciseProgress>, String> {
  ExerciseProgressFamily._()
    : super(
        retry: null,
        name: r'exerciseProgressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExerciseProgressProvider call(String exerciseId) =>
      ExerciseProgressProvider._(argument: exerciseId, from: this);

  @override
  String toString() => r'exerciseProgressProvider';
}
