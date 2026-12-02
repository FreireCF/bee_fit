import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal.dart';
import 'meal_item.dart';

part 'meal_repositories.freezed.dart';

/// Refeições do usuário (spec §10.1). Erros chegam como `AppException`.
abstract interface class MealRepository {
  /// Refeições com `dataHora` em [start, end), em ordem de horário.
  Stream<List<Meal>> watchMealsBetween(
    String uid,
    DateTime start,
    DateTime end,
  );

  /// Refeição pelo id, ou `null` se não existir.
  Stream<Meal?> watchMeal(String uid, String id);

  /// Grava e devolve com o id gerado.
  Future<Meal> addMeal(String uid, Meal meal);

  Future<void> updateMeal(String uid, Meal meal);

  Future<void> deleteMeal(String uid, String id);
}

/// Resultado da análise por IA.
@freezed
abstract class MealAnalysis with _$MealAnalysis {
  const factory MealAnalysis({
    required List<MealItem> items,

    /// Observação curta da IA sobre incertezas, se houver.
    String? note,
  }) = _MealAnalysis;
}

/// Estimativa de itens por IA (spec §10.4). Erros chegam como
/// `AiException` ou `NetworkException`.
abstract interface class MealAnalysisRepository {
  Future<MealAnalysis> analyzeText(String description);

  /// [jpeg]: a foto em memória; ela não é guardada.
  Future<MealAnalysis> analyzePhoto(Uint8List jpeg);
}
