import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/features/meals/data/anthropic_meal_analysis_repository.dart';
import 'package:bee_fit/features/meals/data/meal_analysis_parser.dart';
import 'package:bee_fit/features/meals/data/meal_analysis_prompt.dart';
import 'package:bee_fit/features/meals/domain/meal_item.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';

class _MockClient extends Mock implements http.Client {}

/// Resposta da API com um bloco `tool_use`.
String _response(Map<String, Object?> input) => jsonEncode({
  'content': [
    {'type': 'text', 'text': 'Segue a estimativa.'},
    {
      'type': 'tool_use',
      'id': 'toolu_1',
      'name': MealAnalysisPrompt.toolName,
      'input': input,
    },
  ],
});

Map<String, Object?> _item({
  Object? nome = 'Arroz branco',
  Object? gramas = 120.4,
  Object? kcal = 156.25,
  Object? proteina = 3.04,
  Object? carbo = 33.6,
  Object? gordura = 0.36,
}) => {
  'nome': nome,
  'gramas': gramas,
  'kcal': kcal,
  'proteina': proteina,
  'carbo': carbo,
  'gordura': gordura,
};

Matcher _ai(AiErrorCode code) =>
    isA<AiException>().having((e) => e.code, 'code', code);

void main() {
  group('MealAnalysisParser', () {
    const parser = MealAnalysisParser();

    test('resposta válida: gramas inteiras, resto com 1 casa, origem IA', () {
      final result = parser.parse(
        _response({
          'eh_comida': true,
          'itens': [_item(), _item(nome: ' Feijão ', gramas: 86, kcal: 66)],
          'observacao': 'Considerei feijão carioca.',
        }),
      );
      final rice = result.items.first;
      expect(rice.name, 'Arroz branco');
      expect(rice.grams, 120);
      expect(rice.kcal, 156.3);
      expect(rice.protein, 3.0);
      expect(rice.carbs, 33.6);
      expect(rice.fat, 0.4);
      expect(rice.source, MealItemSource.ai);
      expect(result.items.last.name, 'Feijão');
      expect(result.note, 'Considerei feijão carioca.');
    });

    test('eh_comida = false → sem comida', () {
      expect(
        () => parser.parse(_response({'eh_comida': false, 'itens': []})),
        throwsA(_ai(AiErrorCode.noFood)),
      );
    });

    test('números negativos, não numéricos ou itens vazios → inválida', () {
      for (final input in [
        {'eh_comida': true, 'itens': []},
        {
          'eh_comida': true,
          'itens': [_item(kcal: -1)],
        },
        {
          'eh_comida': true,
          'itens': [_item(gramas: '100')],
        },
        {
          'eh_comida': true,
          'itens': [_item(nome: '')],
        },
        {
          'eh_comida': true,
          'itens': [_item(proteina: null)],
        },
        {'eh_comida': 'sim', 'itens': []},
      ]) {
        expect(
          () => parser.parse(_response(input)),
          throwsA(_ai(AiErrorCode.invalidResponse)),
          reason: '$input',
        );
      }
    });

    test('JSON quebrado ou sem tool_use → inválida', () {
      for (final body in [
        '{"content": [',
        '[]',
        jsonEncode({
          'content': [
            {'type': 'text', 'text': 'Não sei.'},
          ],
        }),
      ]) {
        expect(
          () => parser.parse(body),
          throwsA(_ai(AiErrorCode.invalidResponse)),
        );
      }
    });
  });

  group('AnthropicMealAnalysisRepository', () {
    late _MockClient client;

    setUpAll(() => registerFallbackValue(Uri()));

    setUp(() => client = _MockClient());

    AnthropicMealAnalysisRepository repo([String key = 'chave-de-teste']) =>
        AnthropicMealAnalysisRepository(client, apiKey: key);

    void respond(String body, [int status = 200]) {
      when(
        () => client.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenAnswer((_) async => http.Response.bytes(utf8.encode(body), status));
    }

    test('texto: endpoint, headers, modelo e tool_choice da §10.4', () async {
      respond(
        _response({
          'eh_comida': true,
          'itens': [_item()],
        }),
      );
      final result = await repo().analyzeText('2 colheres de arroz');
      expect(result.items.single.name, 'Arroz branco');

      final call = verify(
        () => client.post(
          captureAny(),
          headers: captureAny(named: 'headers'),
          body: captureAny(named: 'body'),
        ),
      )..called(1);
      expect(call.captured[0], AnthropicMealAnalysisRepository.endpoint);
      expect(call.captured[1], {
        'x-api-key': 'chave-de-teste',
        'anthropic-version': '2023-06-01',
        'content-type': 'application/json',
      });
      final body = jsonDecode(call.captured[2] as String) as Map;
      expect(body['model'], 'claude-sonnet-5-5');
      expect(body['max_tokens'], 4096);
      expect(body.containsKey('temperature'), isFalse);
      expect(body['output_config'], {'effort': 'low'});
      expect(body['system'], MealAnalysisPrompt.system);
      expect(body['tool_choice'], {'type': 'auto'});
      final tool = (body['tools'] as List).single as Map;
      expect(tool['name'], 'registrar_estimativa');
      expect(tool['strict'], isTrue);
      final content = (body['messages'] as List).single['content'] as List;
      expect(content.single, {
        'type': 'text',
        'text': 'Refeição descrita pelo usuário: "2 colheres de arroz"',
      });
    });

    test('foto: bloco de imagem base64 JPEG seguido da instrução', () async {
      respond(
        _response({
          'eh_comida': true,
          'itens': [_item()],
        }),
      );
      await repo().analyzePhoto(Uint8List.fromList([1, 2, 3]));

      final body = jsonDecode(
        verify(
              () => client.post(
                any(),
                headers: any(named: 'headers'),
                body: captureAny(named: 'body'),
              ),
            ).captured.single
            as String,
      ) as Map;
      final content = (body['messages'] as List).single['content'] as List;
      expect(content.first, {
        'type': 'image',
        'source': {
          'type': 'base64',
          'media_type': 'image/jpeg',
          'data': base64Encode([1, 2, 3]),
        },
      });
      expect(content.last, {
        'type': 'text',
        'text': 'Estime os alimentos desta foto de refeição.',
      });
    });

    test('sem chave: não chama a API', () async {
      await expectLater(
        repo('').analyzeText('arroz'),
        throwsA(_ai(AiErrorCode.missingKey)),
      );
      verifyNever(
        () => client.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      );
    });

    test('sem rede, timeout, chave inválida e servidor fora', () async {
      when(
        () => client.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenThrow(const SocketException('offline'));
      await expectLater(
        repo().analyzeText('arroz'),
        throwsA(isA<NetworkException>()),
      );

      when(
        () => client.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenAnswer((_) => Future.error(TimeoutException('lento')));
      await expectLater(
        repo().analyzeText('arroz'),
        throwsA(_ai(AiErrorCode.timeout)),
      );

      respond('{}', 401);
      await expectLater(
        repo().analyzeText('arroz'),
        throwsA(_ai(AiErrorCode.invalidKey)),
      );

      respond('{}', 529);
      await expectLater(
        repo().analyzeText('arroz'),
        throwsA(isA<NetworkException>()),
      );

      respond('{}', 400);
      await expectLater(
        repo().analyzeText('arroz'),
        throwsA(_ai(AiErrorCode.invalidResponse)),
      );
    });
  });
}
