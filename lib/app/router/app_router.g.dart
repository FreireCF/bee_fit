// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Router do app (spec §5): redirect central de auth, shell de 4 abas com
/// uma pilha por aba e as rotas de refeição no navigator raiz.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Router do app (spec §5): redirect central de auth, shell de 4 abas com
/// uma pilha por aba e as rotas de refeição no navigator raiz.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Router do app (spec §5): redirect central de auth, shell de 4 abas com
  /// uma pilha por aba e as rotas de refeição no navigator raiz.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'b821dcfd93b7b3043123e5519d178f45a8550ceb';
