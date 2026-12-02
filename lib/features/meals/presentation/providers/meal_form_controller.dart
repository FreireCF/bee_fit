import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/utils/app_dates.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/anthropic_meal_analysis_repository.dart';
import '../../data/dtos/meal_dto.dart';
import '../../data/firestore_meal_repository.dart';
import '../../domain/meal.dart';
import '../../domain/meal_item.dart';
import '../../domain/meal_repositories.dart';
import '../../domain/meal_type.dart';
import 'meal_providers.dart';

part 'meal_form_controller.freezed.dart';
part 'meal_form_controller.g.dart';

/// Item no formulário: [original] guarda os valores de quando o item chegou
/// (IA, manual ou refeição gravada), base do recálculo das gramas.
@freezed
abstract class EditableMealItem with _$EditableMealItem {
  const factory EditableMealItem({
    required MealItem original,
    required MealItem current,
  }) = _EditableMealItem;

  factory EditableMealItem.of(MealItem item) =>
      EditableMealItem(original: item, current: item);
}

enum AnalysisStatus { idle, loading, error }

/// Estado do formulário da T08/T09.
@freezed
abstract class MealFormState with _$MealFormState {
  const MealFormState._();

  const factory MealFormState({
    /// Id da refeição em edição; `null` na T08.
    String? mealId,
    required MealType type,

    /// O usuário escolheu o tipo: a hora não muda mais a pré-seleção.
    @Default(false) bool typeChosen,
    required DateTime dateTime,
    @Default([]) List<EditableMealItem> items,

    /// Origem da última análise (texto ou foto) nesta edição.
    MealSource? lastAnalysis,

    /// Origem já gravada (edição).
    MealSource? previousSource,
    DateTime? createdAt,
    @Default(AnalysisStatus.idle) AnalysisStatus analysis,
    String? analysisError,

    /// A falha permite repetir a mesma análise (não vale para a chave).
    @Default(false) bool canRetry,

    /// Tipo da análise que falhou (repetir texto ou abrir a foto de novo).
    MealSource? failedAnalysis,
    String? lastText,
    String? note,
    @Default(false) bool saving,

    /// Valores iniciais, para saber se houve alteração (T09).
    required MealType initialType,
    required DateTime initialDateTime,
    @Default([]) List<MealItem> initialItems,
  }) = _MealFormState;

  bool get isEditing => mealId != null;

  List<MealItem> get currentItems => [for (final i in items) i.current];

  NutritionTotals get totals => NutritionTotals.of(currentItems);

  bool get isDirty =>
      type != initialType ||
      dateTime != initialDateTime ||
      !_sameItems(currentItems, initialItems);

  static bool _sameItems(List<MealItem> a, List<MealItem> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Formulário de refeição (T08 nova, T09 edição; spec §4.2).
///
/// [mealId] abre a refeição gravada; [date] (aaaa-MM-dd) e [type] (id do
/// Firestore) vêm da rota da T08.
@riverpod
class MealFormController extends _$MealFormController {
  static const String futureMessage =
      'A data e a hora não podem estar no futuro.';
  static const String noItemsMessage = 'Adicione ao menos um item à refeição.';

  @override
  Future<MealFormState> build({
    String? mealId,
    String? date,
    String? type,
  }) async {
    final now = _minute(ref.read(clockProvider)());
    if (mealId != null) {
      final uid = _uid;
      final meal = await ref
          .read(mealRepositoryProvider)
          .watchMeal(uid, mealId)
          .first;
      if (meal == null) {
        throw const NotFoundException('Esta refeição não existe mais.');
      }
      return MealFormState(
        mealId: meal.id,
        type: meal.type,
        typeChosen: true,
        dateTime: meal.dateTime,
        items: [for (final i in meal.items) EditableMealItem.of(i)],
        previousSource: meal.source,
        createdAt: meal.createdAt,
        initialType: meal.type,
        initialDateTime: meal.dateTime,
        initialItems: meal.items,
      );
    }

    // Outro dia vindo do Histórico: esse dia com a hora atual (nunca no
    // futuro, porque só dias passados ou hoje podem ser escolhidos).
    final day = AppDates.parseIso(date);
    var dateTime = now;
    if (day != null && day.isBefore(AppDates.startOfDay(now))) {
      dateTime = DateTime(day.year, day.month, day.day, now.hour, now.minute);
    }
    final fromRoute = MealDto.typeFromId(type);
    final resolved =
        fromRoute ?? ref.read(mealTypeResolverProvider).resolve(dateTime);
    return MealFormState(
      type: resolved,
      typeChosen: fromRoute != null,
      dateTime: dateTime,
      initialType: resolved,
      initialDateTime: dateTime,
    );
  }

  String get _uid {
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) throw const PermissionException();
    return uid;
  }

  MealFormState get _s => state.requireValue;

  void _set(MealFormState s) => state = AsyncData(s);

  static DateTime _minute(DateTime d) =>
      DateTime(d.year, d.month, d.day, d.hour, d.minute);

  void setType(MealType type) =>
      _set(_s.copyWith(type: type, typeChosen: true));

  /// Muda data/hora e refaz a pré-seleção do tipo, se o usuário ainda não
  /// escolheu um.
  void setDateTime(DateTime dateTime) {
    final s = _s;
    _set(
      s.copyWith(
        dateTime: _minute(dateTime),
        type: s.typeChosen
            ? s.type
            : ref.read(mealTypeResolverProvider).resolve(dateTime),
      ),
    );
  }

  /// Analisa o texto e substitui os itens. Retorna `true` com sucesso.
  Future<bool> analyzeText(String text) {
    final description = text.trim();
    if (description.isEmpty) return Future.value(false);
    return _analyze(
      MealSource.text,
      (repo) => repo.analyzeText(description),
      lastText: description,
    );
  }

  /// Analisa a foto e substitui os itens. Os bytes não são guardados.
  Future<bool> analyzePhoto(Uint8List jpeg) =>
      _analyze(MealSource.photo, (repo) => repo.analyzePhoto(jpeg));

  Future<bool> _analyze(
    MealSource kind,
    Future<MealAnalysis> Function(MealAnalysisRepository repo) run, {
    String? lastText,
  }) async {
    _set(
      _s.copyWith(
        analysis: AnalysisStatus.loading,
        analysisError: null,
        failedAnalysis: null,
        lastText: lastText ?? _s.lastText,
      ),
    );
    try {
      final result = await run(ref.read(mealAnalysisRepositoryProvider));
      if (!ref.mounted) return false;
      _set(
        _s.copyWith(
          analysis: AnalysisStatus.idle,
          items: [for (final i in result.items) EditableMealItem.of(i)],
          lastAnalysis: kind,
          note: result.note,
        ),
      );
      return true;
    } on AppException catch (e) {
      if (!ref.mounted) return false;
      _set(
        _s.copyWith(
          analysis: AnalysisStatus.error,
          analysisError: e.message,
          canRetry:
              !(e is AiException &&
                  (e.code == AiErrorCode.missingKey ||
                      e.code == AiErrorCode.invalidKey)),
          failedAnalysis: kind,
        ),
      );
      return false;
    }
  }

  /// Fecha a mensagem de erro da análise.
  void dismissAnalysisError() =>
      _set(_s.copyWith(analysis: AnalysisStatus.idle, analysisError: null));

  /// Novas gramas: recalcula a partir dos valores originais do item.
  void setItemGrams(int index, double grams) {
    final items = [..._s.items];
    final item = items[index];
    items[index] = item.copyWith(
      current: ref.read(mealItemScalerProvider).scale(item.original, grams),
    );
    _set(_s.copyWith(items: items));
  }

  /// Remove e devolve o item, para o "Desfazer".
  EditableMealItem removeItem(int index) {
    final items = [..._s.items];
    final removed = items.removeAt(index);
    _set(_s.copyWith(items: items));
    return removed;
  }

  void insertItem(int index, EditableMealItem item) {
    final items = [..._s.items];
    items.insert(index.clamp(0, items.length), item);
    _set(_s.copyWith(items: items));
  }

  void addManualItem(MealItem item) => _set(
    _s.copyWith(
      items: [
        ..._s.items,
        EditableMealItem.of(item.copyWith(source: MealItemSource.manual)),
      ],
      analysis: AnalysisStatus.idle,
      analysisError: null,
    ),
  );

  /// Grava e devolve a refeição. Lança [ValidationException] se faltar item
  /// ou a data estiver no futuro.
  Future<Meal> save() async {
    final s = _s;
    if (s.items.isEmpty) throw const ValidationException(noItemsMessage);
    final now = ref.read(clockProvider)();
    if (s.dateTime.isAfter(now)) {
      throw const ValidationException(futureMessage);
    }
    _set(s.copyWith(saving: true));
    try {
      final uid = _uid;
      final items = s.currentItems;
      final meal = Meal(
        id: s.mealId ?? '',
        type: s.type,
        dateTime: s.dateTime,
        items: items,
        source: ref
            .read(mealSourceResolverProvider)
            .resolve(
              items,
              lastAnalysis: s.lastAnalysis,
              previous: s.previousSource,
            ),
        createdAt: s.createdAt ?? now,
        updatedAt: now,
      );
      final repository = ref.read(mealRepositoryProvider);
      if (s.isEditing) {
        await repository.updateMeal(uid, meal);
        return meal;
      }
      return await repository.addMeal(uid, meal);
    } finally {
      if (ref.mounted) _set(_s.copyWith(saving: false));
    }
  }

  Future<void> delete() async {
    final id = _s.mealId;
    if (id == null) return;
    await ref.read(mealRepositoryProvider).deleteMeal(_uid, id);
  }
}
