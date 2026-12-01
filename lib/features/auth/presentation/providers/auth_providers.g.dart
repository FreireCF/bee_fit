// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Usuário logado (ou `null`). Fonte do redirect central (spec §5.2) e de
/// todos os providers que dependem do usuário (spec §9).

@ProviderFor(authState)
final authStateProvider = AuthStateProvider._();

/// Usuário logado (ou `null`). Fonte do redirect central (spec §5.2) e de
/// todos os providers que dependem do usuário (spec §9).

final class AuthStateProvider
    extends
        $FunctionalProvider<AsyncValue<AuthUser?>, AuthUser?, Stream<AuthUser?>>
    with $FutureModifier<AuthUser?>, $StreamProvider<AuthUser?> {
  /// Usuário logado (ou `null`). Fonte do redirect central (spec §5.2) e de
  /// todos os providers que dependem do usuário (spec §9).
  AuthStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateHash();

  @$internal
  @override
  $StreamProviderElement<AuthUser?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<AuthUser?> create(Ref ref) {
    return authState(ref);
  }
}

String _$authStateHash() => r'77a1bfaaf734442d65c4e40dc4ac34ec55b85f7f';

/// Encerra a sessão. O redirect leva ao Login (spec §4.10).

@ProviderFor(SignOutController)
final signOutControllerProvider = SignOutControllerProvider._();

/// Encerra a sessão. O redirect leva ao Login (spec §4.10).
final class SignOutControllerProvider
    extends $AsyncNotifierProvider<SignOutController, void> {
  /// Encerra a sessão. O redirect leva ao Login (spec §4.10).
  SignOutControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signOutControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signOutControllerHash();

  @$internal
  @override
  SignOutController create() => SignOutController();
}

String _$signOutControllerHash() => r'71700a9f4273dbb1fefb35431d18a841e7617a23';

/// Encerra a sessão. O redirect leva ao Login (spec §4.10).

abstract class _$SignOutController extends $AsyncNotifier<void> {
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
