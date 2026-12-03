// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_profile_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Salva a T21 (spec §4.8): recalcula `metaKcalCalculada` e grava ou apaga
/// a meta manual.

@ProviderFor(EditProfileController)
final editProfileControllerProvider = EditProfileControllerProvider._();

/// Salva a T21 (spec §4.8): recalcula `metaKcalCalculada` e grava ou apaga
/// a meta manual.
final class EditProfileControllerProvider
    extends $AsyncNotifierProvider<EditProfileController, void> {
  /// Salva a T21 (spec §4.8): recalcula `metaKcalCalculada` e grava ou apaga
  /// a meta manual.
  EditProfileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editProfileControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editProfileControllerHash();

  @$internal
  @override
  EditProfileController create() => EditProfileController();
}

String _$editProfileControllerHash() =>
    r'c4aca14742b46b90985429d0a6f8c8f9bc5e2de7';

/// Salva a T21 (spec §4.8): recalcula `metaKcalCalculada` e grava ou apaga
/// a meta manual.

abstract class _$EditProfileController extends $AsyncNotifier<void> {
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
