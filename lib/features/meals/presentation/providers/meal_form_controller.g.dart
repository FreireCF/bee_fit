// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
///
/// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
/// Firestore) vêm da rota da T08.

@ProviderFor(MealFormController)
final mealFormControllerProvider = MealFormControllerFamily._();

/// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
///
/// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
/// Firestore) vêm da rota da T08.
final class MealFormControllerProvider
    extends $AsyncNotifierProvider<MealFormController, MealFormState> {
  /// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
  ///
  /// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
  /// Firestore) vêm da rota da T08.
  MealFormControllerProvider._({
    required MealFormControllerFamily super.from,
    required ({String? mealId, String? date, String? type}) super.argument,
  }) : super(
         retry: null,
         name: r'mealFormControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mealFormControllerHash();

  @override
  String toString() {
    return r'mealFormControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  MealFormController create() => MealFormController();

  @override
  bool operator ==(Object other) {
    return other is MealFormControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mealFormControllerHash() =>
    r'8dcd4787ad2111fbab815418c3e4ca2b8ff9ccff';

/// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
///
/// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
/// Firestore) vêm da rota da T08.

final class MealFormControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          MealFormController,
          AsyncValue<MealFormState>,
          MealFormState,
          FutureOr<MealFormState>,
          ({String? mealId, String? date, String? type})
        > {
  MealFormControllerFamily._()
    : super(
        retry: null,
        name: r'mealFormControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
  ///
  /// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
  /// Firestore) vêm da rota da T08.

  MealFormControllerProvider call({
    String? mealId,
    String? date,
    String? type,
  }) => MealFormControllerProvider._(
    argument: (mealId: mealId, date: date, type: type),
    from: this,
  );

  @override
  String toString() => r'mealFormControllerProvider';
}

/// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
///
/// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
/// Firestore) vêm da rota da T08.

abstract class _$MealFormController extends $AsyncNotifier<MealFormState> {
  late final _$args =
      ref.$arg as ({String? mealId, String? date, String? type});
  String? get mealId => _$args.mealId;
  String? get date => _$args.date;
  String? get type => _$args.type;

  FutureOr<MealFormState> build({String? mealId, String? date, String? type});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MealFormState>, MealFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MealFormState>, MealFormState>,
              AsyncValue<MealFormState>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(mealId: _$args.mealId, date: _$args.date, type: _$args.type),
    );
  }
}
