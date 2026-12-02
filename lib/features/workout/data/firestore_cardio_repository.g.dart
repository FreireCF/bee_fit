// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firestore_cardio_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cardioRepository)
final cardioRepositoryProvider = CardioRepositoryProvider._();

final class CardioRepositoryProvider
    extends
        $FunctionalProvider<
          CardioRepository,
          CardioRepository,
          CardioRepository
        >
    with $Provider<CardioRepository> {
  CardioRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cardioRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cardioRepositoryHash();

  @$internal
  @override
  $ProviderElement<CardioRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CardioRepository create(Ref ref) {
    return cardioRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CardioRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CardioRepository>(value),
    );
  }
}

String _$cardioRepositoryHash() => r'5bfdeed2261c934ab5ae085a83fe78913975a8af';
