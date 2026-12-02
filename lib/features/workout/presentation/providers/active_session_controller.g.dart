// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ações da sessão em andamento (spec §4.3). O estado indica o andamento
/// das ações demoradas (iniciar, finalizar, descartar).
///
/// Mantém uma cópia local da sessão: cada edição é aplicada nela na hora,
/// e a gravação no Firestore é feita em seguida. Reps e carga digitadas são
/// gravadas com um pequeno atraso, para não gravar a cada tecla.

@ProviderFor(ActiveSessionController)
final activeSessionControllerProvider = ActiveSessionControllerProvider._();

/// Ações da sessão em andamento (spec §4.3). O estado indica o andamento
/// das ações demoradas (iniciar, finalizar, descartar).
///
/// Mantém uma cópia local da sessão: cada edição é aplicada nela na hora,
/// e a gravação no Firestore é feita em seguida. Reps e carga digitadas são
/// gravadas com um pequeno atraso, para não gravar a cada tecla.
final class ActiveSessionControllerProvider
    extends $AsyncNotifierProvider<ActiveSessionController, void> {
  /// Ações da sessão em andamento (spec §4.3). O estado indica o andamento
  /// das ações demoradas (iniciar, finalizar, descartar).
  ///
  /// Mantém uma cópia local da sessão: cada edição é aplicada nela na hora,
  /// e a gravação no Firestore é feita em seguida. Reps e carga digitadas são
  /// gravadas com um pequeno atraso, para não gravar a cada tecla.
  ActiveSessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeSessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeSessionControllerHash();

  @$internal
  @override
  ActiveSessionController create() => ActiveSessionController();
}

String _$activeSessionControllerHash() =>
    r'9a23eec3707602d8edbc42e0366ab6eb00017a55';

/// Ações da sessão em andamento (spec §4.3). O estado indica o andamento
/// das ações demoradas (iniciar, finalizar, descartar).
///
/// Mantém uma cópia local da sessão: cada edição é aplicada nela na hora,
/// e a gravação no Firestore é feita em seguida. Reps e carga digitadas são
/// gravadas com um pequeno atraso, para não gravar a cada tecla.

abstract class _$ActiveSessionController extends $AsyncNotifier<void> {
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
