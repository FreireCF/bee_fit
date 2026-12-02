// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(activeSessionEditor)
final activeSessionEditorProvider = ActiveSessionEditorProvider._();

final class ActiveSessionEditorProvider
    extends
        $FunctionalProvider<
          ActiveSessionEditor,
          ActiveSessionEditor,
          ActiveSessionEditor
        >
    with $Provider<ActiveSessionEditor> {
  ActiveSessionEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeSessionEditorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeSessionEditorHash();

  @$internal
  @override
  $ProviderElement<ActiveSessionEditor> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ActiveSessionEditor create(Ref ref) {
    return activeSessionEditor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActiveSessionEditor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ActiveSessionEditor>(value),
    );
  }
}

String _$activeSessionEditorHash() =>
    r'10f0b4bdce9ebf3996fc9c193d73027a73c98951';

@ProviderFor(sessionStatusResolver)
final sessionStatusResolverProvider = SessionStatusResolverProvider._();

final class SessionStatusResolverProvider
    extends
        $FunctionalProvider<
          SessionStatusResolver,
          SessionStatusResolver,
          SessionStatusResolver
        >
    with $Provider<SessionStatusResolver> {
  SessionStatusResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionStatusResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionStatusResolverHash();

  @$internal
  @override
  $ProviderElement<SessionStatusResolver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionStatusResolver create(Ref ref) {
    return sessionStatusResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionStatusResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionStatusResolver>(value),
    );
  }
}

String _$sessionStatusResolverHash() =>
    r'48e3f089e4acfb783ab40efb12a4f20ef72d37df';

@ProviderFor(sessionFinisher)
final sessionFinisherProvider = SessionFinisherProvider._();

final class SessionFinisherProvider
    extends
        $FunctionalProvider<SessionFinisher, SessionFinisher, SessionFinisher>
    with $Provider<SessionFinisher> {
  SessionFinisherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionFinisherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionFinisherHash();

  @$internal
  @override
  $ProviderElement<SessionFinisher> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SessionFinisher create(Ref ref) {
    return sessionFinisher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionFinisher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionFinisher>(value),
    );
  }
}

String _$sessionFinisherHash() => r'cdf19453636f837ed8e93f71178d796cc70ab049';

/// Catálogo empacotado, carregado uma vez.

@ProviderFor(catalog)
final catalogProvider = CatalogProvider._();

/// Catálogo empacotado, carregado uma vez.

final class CatalogProvider
    extends $FunctionalProvider<AsyncValue<Catalog>, Catalog, FutureOr<Catalog>>
    with $FutureModifier<Catalog>, $FutureProvider<Catalog> {
  /// Catálogo empacotado, carregado uma vez.
  CatalogProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'catalogProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$catalogHash();

  @$internal
  @override
  $FutureProviderElement<Catalog> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Catalog> create(Ref ref) {
    return catalog(ref);
  }
}

String _$catalogHash() => r'13df05ac98d6a751958905adbefb61eb327ebc22';

/// Sessão em andamento do usuário logado, ou `null`.

@ProviderFor(activeSession)
final activeSessionProvider = ActiveSessionProvider._();

/// Sessão em andamento do usuário logado, ou `null`.

final class ActiveSessionProvider
    extends
        $FunctionalProvider<
          AsyncValue<ActiveSession?>,
          ActiveSession?,
          Stream<ActiveSession?>
        >
    with $FutureModifier<ActiveSession?>, $StreamProvider<ActiveSession?> {
  /// Sessão em andamento do usuário logado, ou `null`.
  ActiveSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeSessionHash();

  @$internal
  @override
  $StreamProviderElement<ActiveSession?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<ActiveSession?> create(Ref ref) {
    return activeSession(ref);
  }
}

String _$activeSessionHash() => r'444643eb9ddd72430836f5fbbea94971ccb7c94c';

/// Histórico do exercício nas sessões finalizadas (T14).

@ProviderFor(exerciseHistory)
final exerciseHistoryProvider = ExerciseHistoryFamily._();

/// Histórico do exercício nas sessões finalizadas (T14).

final class ExerciseHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExerciseHistory>,
          ExerciseHistory,
          FutureOr<ExerciseHistory>
        >
    with $FutureModifier<ExerciseHistory>, $FutureProvider<ExerciseHistory> {
  /// Histórico do exercício nas sessões finalizadas (T14).
  ExerciseHistoryProvider._({
    required ExerciseHistoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'exerciseHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$exerciseHistoryHash();

  @override
  String toString() {
    return r'exerciseHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ExerciseHistory> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ExerciseHistory> create(Ref ref) {
    final argument = this.argument as String;
    return exerciseHistory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ExerciseHistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$exerciseHistoryHash() => r'5e88bfdbdc0c252b5c966e927648719a0cc4bfd5';

/// Histórico do exercício nas sessões finalizadas (T14).

final class ExerciseHistoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ExerciseHistory>, String> {
  ExerciseHistoryFamily._()
    : super(
        retry: null,
        name: r'exerciseHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Histórico do exercício nas sessões finalizadas (T14).

  ExerciseHistoryProvider call(String exerciseId) =>
      ExerciseHistoryProvider._(argument: exerciseId, from: this);

  @override
  String toString() => r'exerciseHistoryProvider';
}

/// Última sessão finalizada neste uso do app, mostrada no Resumo (T16).

@ProviderFor(LastFinishedSession)
final lastFinishedSessionProvider = LastFinishedSessionProvider._();

/// Última sessão finalizada neste uso do app, mostrada no Resumo (T16).
final class LastFinishedSessionProvider
    extends $NotifierProvider<LastFinishedSession, WorkoutSession?> {
  /// Última sessão finalizada neste uso do app, mostrada no Resumo (T16).
  LastFinishedSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lastFinishedSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lastFinishedSessionHash();

  @$internal
  @override
  LastFinishedSession create() => LastFinishedSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkoutSession? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkoutSession?>(value),
    );
  }
}

String _$lastFinishedSessionHash() =>
    r'dd4e156b9f583b532d7ede0162e4f1d26506d1b0';

/// Última sessão finalizada neste uso do app, mostrada no Resumo (T16).

abstract class _$LastFinishedSession extends $Notifier<WorkoutSession?> {
  WorkoutSession? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WorkoutSession?, WorkoutSession?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkoutSession?, WorkoutSession?>,
              WorkoutSession?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
