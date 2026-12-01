// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Cadastro (spec §4.10): o passo 1 só valida localmente; "Criar conta" no
/// passo 2 cria a conta e grava `users/{uid}` com as metas.
///
/// Se o usuário já estiver logado sem perfil (falha entre criar a conta e
/// gravar o perfil, spec §5.2), o passo 2 só grava o perfil.

@ProviderFor(SignupController)
final signupControllerProvider = SignupControllerProvider._();

/// Cadastro (spec §4.10): o passo 1 só valida localmente; "Criar conta" no
/// passo 2 cria a conta e grava `users/{uid}` com as metas.
///
/// Se o usuário já estiver logado sem perfil (falha entre criar a conta e
/// gravar o perfil, spec §5.2), o passo 2 só grava o perfil.
final class SignupControllerProvider
    extends $NotifierProvider<SignupController, SignupState> {
  /// Cadastro (spec §4.10): o passo 1 só valida localmente; "Criar conta" no
  /// passo 2 cria a conta e grava `users/{uid}` com as metas.
  ///
  /// Se o usuário já estiver logado sem perfil (falha entre criar a conta e
  /// gravar o perfil, spec §5.2), o passo 2 só grava o perfil.
  SignupControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signupControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signupControllerHash();

  @$internal
  @override
  SignupController create() => SignupController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignupState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignupState>(value),
    );
  }
}

String _$signupControllerHash() => r'172edc3ae05345cfc9c79b69d22f4c1a8c3075c2';

/// Cadastro (spec §4.10): o passo 1 só valida localmente; "Criar conta" no
/// passo 2 cria a conta e grava `users/{uid}` com as metas.
///
/// Se o usuário já estiver logado sem perfil (falha entre criar a conta e
/// gravar o perfil, spec §5.2), o passo 2 só grava o perfil.

abstract class _$SignupController extends $Notifier<SignupState> {
  SignupState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SignupState, SignupState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignupState, SignupState>,
              SignupState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
