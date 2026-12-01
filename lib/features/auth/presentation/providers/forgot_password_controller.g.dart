// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Envio do e-mail de redefinição de senha (T03, spec §4.10).
///
/// O estado é `true` depois do envio. Para não revelar quais e-mails têm
/// conta, erros de credencial também resultam em `true` (mensagem neutra).
/// Só falhas de rede e excesso de tentativas viram erro.

@ProviderFor(ForgotPasswordController)
final forgotPasswordControllerProvider = ForgotPasswordControllerProvider._();

/// Envio do e-mail de redefinição de senha (T03, spec §4.10).
///
/// O estado é `true` depois do envio. Para não revelar quais e-mails têm
/// conta, erros de credencial também resultam em `true` (mensagem neutra).
/// Só falhas de rede e excesso de tentativas viram erro.
final class ForgotPasswordControllerProvider
    extends $AsyncNotifierProvider<ForgotPasswordController, bool> {
  /// Envio do e-mail de redefinição de senha (T03, spec §4.10).
  ///
  /// O estado é `true` depois do envio. Para não revelar quais e-mails têm
  /// conta, erros de credencial também resultam em `true` (mensagem neutra).
  /// Só falhas de rede e excesso de tentativas viram erro.
  ForgotPasswordControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgotPasswordControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgotPasswordControllerHash();

  @$internal
  @override
  ForgotPasswordController create() => ForgotPasswordController();
}

String _$forgotPasswordControllerHash() =>
    r'de3ff5962d6085f3d7978186b4f2163c6c2fac40';

/// Envio do e-mail de redefinição de senha (T03, spec §4.10).
///
/// O estado é `true` depois do envio. Para não revelar quais e-mails têm
/// conta, erros de credencial também resultam em `true` (mensagem neutra).
/// Só falhas de rede e excesso de tentativas viram erro.

abstract class _$ForgotPasswordController extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
