import 'dart:async';
import 'dart:typed_data';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/meals/domain/meal.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:bee_fit/features/meals/domain/meal_repositories.dart';
import 'package:bee_fit/features/meals/domain/meal_type.dart';

/// Item de exemplo (IA por padrão).
MealItem sampleItem(
  String name, {
  double grams = 100,
  double kcal = 130,
  double protein = 2.5,
  double carbs = 28,
  double fat = 0.3,
  MealItemSource source = MealItemSource.ai,
}) => MealItem(
  name: name,
  grams: grams,
  kcal: kcal,
  protein: protein,
  carbs: carbs,
  fat: fat,
  source: source,
);

/// Refeição de exemplo gravada.
Meal sampleMeal(
  String id,
  DateTime at, {
  MealType type = MealType.lunch,
  List<MealItem>? items,
  MealSource source = MealSource.text,
}) => Meal(
  id: id,
  type: type,
  dateTime: at,
  items: items ?? [sampleItem('Arroz branco'), sampleItem('Feijão', kcal: 76)],
  source: source,
  createdAt: at,
  updatedAt: at,
);

/// [MealRepository] em memória para testes.
class FakeMealRepository implements MealRepository {
  FakeMealRepository([List<Meal>? initial]) : meals = [...?initial];

  final List<Meal> meals;
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  /// Se definido, as leituras emitem este erro.
  AppException? watchError;

  void _emit() => _changes.add(null);

  List<Meal> _between(DateTime start, DateTime end) =>
      meals
          .where((m) => !m.dateTime.isBefore(start) && m.dateTime.isBefore(end))
          .toList()
        ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  Meal? _byId(String id) {
    for (final m in meals) {
      if (m.id == id) return m;
    }
    return null;
  }

  @override
  Stream<List<Meal>> watchMealsBetween(
    String uid,
    DateTime start,
    DateTime end,
  ) async* {
    final error = watchError;
    if (error != null) throw error;
    yield _between(start, end);
    yield* _changes.stream.map((_) => _between(start, end));
  }

  @override
  Stream<Meal?> watchMeal(String uid, String id) async* {
    final error = watchError;
    if (error != null) throw error;
    yield _byId(id);
    yield* _changes.stream.map((_) => _byId(id));
  }

  @override
  Future<Meal> addMeal(String uid, Meal meal) async {
    final saved = meal.copyWith(id: 'm${_nextId++}');
    meals.add(saved);
    _emit();
    return saved;
  }

  @override
  Future<void> updateMeal(String uid, Meal meal) async {
    meals[meals.indexWhere((m) => m.id == meal.id)] = meal;
    _emit();
  }

  @override
  Future<void> deleteMeal(String uid, String id) async {
    meals.removeWhere((m) => m.id == id);
    _emit();
  }
}

/// [MealAnalysisRepository] controlável nos testes.
class FakeMealAnalysisRepository implements MealAnalysisRepository {
  /// Resultado das próximas análises.
  MealAnalysis result = MealAnalysis(
    items: [
      sampleItem('Ovos mexidos', kcal: 180, protein: 12, carbs: 1, fat: 14),
      sampleItem('Pão francês', grams: 50, kcal: 150, protein: 4.5, carbs: 29),
    ],
  );

  /// Se definido, as análises lançam este erro.
  AppException? error;

  /// Se definido, a análise espera por ele (para ver o loading).
  Completer<void>? gate;

  final List<String> texts = [];
  int photos = 0;

  Future<MealAnalysis> _run() async {
    await gate?.future;
    final e = error;
    if (e != null) throw e;
    return result;
  }

  @override
  Future<MealAnalysis> analyzeText(String description) {
    texts.add(description);
    return _run();
  }

  @override
  Future<MealAnalysis> analyzePhoto(Uint8List jpeg) {
    photos++;
    return _run();
  }
}
