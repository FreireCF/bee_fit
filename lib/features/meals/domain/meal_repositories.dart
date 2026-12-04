import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'meal.dart';
import 'meal_item.dart';

part 'meal_repositories.freezed.dart';

abstract interface class MealRepository {
  Stream<List<Meal>> watchMealsBetween(
    String uid,
    DateTime start,
    DateTime end,
  );

  Stream<Meal?> watchMeal(String uid, String id);

  Future<Meal> addMeal(String uid, Meal meal);

  Future<void> updateMeal(String uid, Meal meal);

  Future<void> deleteMeal(String uid, String id);
}

@freezed
abstract class MealAnalysis with _$MealAnalysis {
  const factory MealAnalysis({required List<MealItem> items, String? note}) =
      _MealAnalysis;
}

abstract interface class MealAnalysisRepository {
  Future<MealAnalysis> analyzeText(String description);

  Future<MealAnalysis> analyzePhoto(Uint8List jpeg);
}
