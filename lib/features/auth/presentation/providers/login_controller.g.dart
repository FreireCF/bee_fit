// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Login por e-mail e senha (T02). Em caso de sucesso, o redirect leva à
/// Home; o erro fica no estado para a tela mostrar o SnackBar.

@ProviderFor(LoginController)
final loginControllerProvider = LoginControllerProvider._();

/// Login por e-mail e senha (T02). Em caso de sucesso, o redirect leva à
/// Home; o erro fica no estado para a tela mostrar o SnackBar.
final class LoginControllerProvider
    extends $AsyncNotifierProvider<LoginController, void> {
  /// Login por e-mail e senha (T02). Em caso de sucesso, o redirect leva à
  /// Home; o erro fica no estado para a tela mostrar o SnackBar.
  LoginControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginControllerHash();

  @$internal
  @override
  LoginController create() => LoginController();
}

String _$loginControllerHash() => r'c477b6802a2dd7c7f7934c2d8627956121b3ddd2';

/// Login por e-mail e senha (T02). Em caso de sucesso, o redirect leva à
/// Home; o erro fica no estado para a tela mostrar o SnackBar.

abstract class _$LoginController extends $AsyncNotifier<void> {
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
