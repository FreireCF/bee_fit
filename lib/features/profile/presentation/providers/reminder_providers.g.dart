// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reminderPlanner)
final reminderPlannerProvider = ReminderPlannerProvider._();

final class ReminderPlannerProvider
    extends
        $FunctionalProvider<ReminderPlanner, ReminderPlanner, ReminderPlanner>
    with $Provider<ReminderPlanner> {
  ReminderPlannerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderPlannerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderPlannerHash();

  @$internal
  @override
  $ProviderElement<ReminderPlanner> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReminderPlanner create(Ref ref) {
    return reminderPlanner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReminderPlanner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReminderPlanner>(value),
    );
  }
}

String _$reminderPlannerHash() => r'c18042d8e672d7211927683c48a79c32114ccb85';

/// Mantém o lembrete diário em dia (spec §4.9). Reagenda na abertura do
/// app, depois de qualquer registro (o streak muda) e ao mudar as
/// configurações; com o lembrete desligado ou sem login, cancela tudo.
///
/// Fica ativo enquanto o app estiver aberto (o `BeeFitApp` o observa).

@ProviderFor(reminderSync)
final reminderSyncProvider = ReminderSyncProvider._();

/// Mantém o lembrete diário em dia (spec §4.9). Reagenda na abertura do
/// app, depois de qualquer registro (o streak muda) e ao mudar as
/// configurações; com o lembrete desligado ou sem login, cancela tudo.
///
/// Fica ativo enquanto o app estiver aberto (o `BeeFitApp` o observa).

final class ReminderSyncProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Mantém o lembrete diário em dia (spec §4.9). Reagenda na abertura do
  /// app, depois de qualquer registro (o streak muda) e ao mudar as
  /// configurações; com o lembrete desligado ou sem login, cancela tudo.
  ///
  /// Fica ativo enquanto o app estiver aberto (o `BeeFitApp` o observa).
  ReminderSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderSyncHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return reminderSync(ref);
  }
}

String _$reminderSyncHash() => r'98c3c70fe5b4d6148a1c5c20c34ef43caec6505e';

/// Configurações da T22, salvas na hora no perfil (spec §4.8).

@ProviderFor(ReminderSettingsController)
final reminderSettingsControllerProvider =
    ReminderSettingsControllerProvider._();

/// Configurações da T22, salvas na hora no perfil (spec §4.8).
final class ReminderSettingsControllerProvider
    extends $AsyncNotifierProvider<ReminderSettingsController, void> {
  /// Configurações da T22, salvas na hora no perfil (spec §4.8).
  ReminderSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderSettingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderSettingsControllerHash();

  @$internal
  @override
  ReminderSettingsController create() => ReminderSettingsController();
}

String _$reminderSettingsControllerHash() =>
    r'67bf5184a7276545c37db56af5395db1f21822ad';

/// Configurações da T22, salvas na hora no perfil (spec §4.8).

abstract class _$ReminderSettingsController extends $AsyncNotifier<void> {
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
