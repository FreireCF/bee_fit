import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/meal_repositories.dart';
import 'meal_analysis_parser.dart';
import 'meal_analysis_prompt.dart';

part 'anthropic_meal_analysis_repository.g.dart';

@Riverpod(keepAlive: true)
http.Client httpClient(Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
}

@Riverpod(keepAlive: true)
MealAnalysisRepository mealAnalysisRepository(Ref ref) =>
    AnthropicMealAnalysisRepository(
      ref.watch(httpClientProvider),
      apiKey: Env.anthropicApiKey,
    );

/// Análise de refeição pela API de mensagens da Anthropic (spec §10.4).
///
/// Chamada direta do app (decisão do MVP). A chave vem do `--dart-define` e
/// nunca é logada.
class AnthropicMealAnalysisRepository implements MealAnalysisRepository {
  AnthropicMealAnalysisRepository(
    this._client, {
    required this._apiKey,
    this._parser = const MealAnalysisParser(),
  });

  static final Uri endpoint = Uri.parse(
    'https://api.anthropic.com/v1/messages',
  );
  static const Duration timeout = Duration(seconds: 30);

  final http.Client _client;
  final String _apiKey;
  final MealAnalysisParser _parser;

  @override
  Future<MealAnalysis> analyzeText(String description) => _send([
    {'type': 'text', 'text': MealAnalysisPrompt.textMessage(description)},
  ]);

  @override
  Future<MealAnalysis> analyzePhoto(Uint8List jpeg) => _send([
    {
      'type': 'image',
      'source': {
        'type': 'base64',
        'media_type': 'image/jpeg',
        'data': base64Encode(jpeg),
      },
    },
    {'type': 'text', 'text': MealAnalysisPrompt.photoMessage},
  ]);

  /// Corpo da requisição (exposto para testes).
  @visibleForTesting
  static Map<String, Object> requestBody(List<Map<String, Object>> content) => {
    'model': MealAnalysisPrompt.model,
    'max_tokens': MealAnalysisPrompt.maxTokens,
    'output_config': {'effort': MealAnalysisPrompt.effort},
    'system': MealAnalysisPrompt.system,
    'tools': [MealAnalysisPrompt.tool],
    'tool_choice': {'type': 'auto'},
    'messages': [
      {'role': 'user', 'content': content},
    ],
  };

  Future<MealAnalysis> _send(List<Map<String, Object>> content) async {
    if (_apiKey.isEmpty) throw AiException.fromCode(AiErrorCode.missingKey);
    final http.Response response;
    try {
      response = await _client
          .post(
            endpoint,
            headers: {
              'x-api-key': _apiKey,
              'anthropic-version': '2023-06-01',
              'content-type': 'application/json',
            },
            body: jsonEncode(requestBody(content)),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw AiException.fromCode(AiErrorCode.timeout);
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }
    if (response.statusCode != 200) {
      debugPrint('Análise de refeição: HTTP ${response.statusCode}');
      if (response.statusCode == 401 || response.statusCode == 403) {
        throw AiException.fromCode(AiErrorCode.invalidKey);
      }
      if (response.statusCode >= 500 || response.statusCode == 429) {
        throw const NetworkException(
          'Serviço de análise indisponível. Tente novamente em instantes.',
        );
      }
      throw AiException.fromCode(AiErrorCode.invalidResponse);
    }
    return _parser.parse(utf8.decode(response.bodyBytes));
  }
}
