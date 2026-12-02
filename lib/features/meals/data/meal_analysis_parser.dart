import 'dart:convert';

import '../../../core/errors/app_exception.dart';
import '../domain/meal_item.dart';
import '../domain/meal_repositories.dart';
import 'meal_analysis_prompt.dart';

/// Lê a resposta da API de mensagens e valida o `input` da ferramenta
/// (spec §10.4).
class MealAnalysisParser {
  const MealAnalysisParser();

  MealAnalysis parse(String body) {
    final Object? json;
    try {
      json = jsonDecode(body);
    } on FormatException {
      throw _invalid();
    }
    if (json is! Map<String, dynamic>) throw _invalid();
    final content = json['content'];
    if (content is! List) throw _invalid();
    final block = content.whereType<Map<String, dynamic>>().where(
      (b) =>
          b['type'] == 'tool_use' && b['name'] == MealAnalysisPrompt.toolName,
    );
    if (block.isEmpty) throw _invalid();
    final input = block.first['input'];
    if (input is! Map<String, dynamic>) throw _invalid();
    return parseInput(input);
  }

  /// Valida o `input` da ferramenta `registrar_estimativa`.
  MealAnalysis parseInput(Map<String, dynamic> input) {
    final isFood = input['eh_comida'];
    final rawItems = input['itens'];
    if (isFood is! bool || rawItems is! List) throw _invalid();
    if (!isFood) throw AiException.fromCode(AiErrorCode.noFood);
    if (rawItems.isEmpty) throw _invalid();

    final items = [for (final raw in rawItems) _item(raw)];
    final note = input['observacao'];
    return MealAnalysis(
      items: items,
      note: note is String && note.trim().isNotEmpty ? note.trim() : null,
    );
  }

  MealItem _item(Object? raw) {
    if (raw is! Map<String, dynamic>) throw _invalid();
    final name = raw['nome'];
    if (name is! String || name.trim().isEmpty) throw _invalid();
    return MealItem(
      name: name.trim(),
      grams: _number(raw['gramas']).roundToDouble(),
      kcal: _round1(_number(raw['kcal'])),
      protein: _round1(_number(raw['proteina'])),
      carbs: _round1(_number(raw['carbo'])),
      fat: _round1(_number(raw['gordura'])),
      source: MealItemSource.ai,
    );
  }

  double _number(Object? v) {
    if (v is! num || v.isNaN || v.isInfinite || v < 0) throw _invalid();
    return v.toDouble();
  }

  static double _round1(double v) => (v * 10).roundToDouble() / 10;

  static AiException _invalid() =>
      AiException.fromCode(AiErrorCode.invalidResponse);
}
