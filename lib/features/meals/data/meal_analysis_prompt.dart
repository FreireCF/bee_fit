/// Prompt e contrato da análise de refeição (spec §10.4).
abstract final class MealAnalysisPrompt {
  static const String model = 'claude-sonnet-5-5';
  static const int maxTokens = 4096;

  /// Esforço de raciocínio: estimar calorias é tarefa simples, e `low`
  /// mantém a resposta rápida (bem abaixo do timeout de 30 s).
  static const String effort = 'low';
  static const String toolName = 'registrar_estimativa';

  static const String system = '''
Você é um nutricionista que estima a composição de refeições para um app brasileiro de dieta e treino.
Regras:
- Responda SEMPRE chamando a ferramenta registrar_estimativa. Nunca responda em texto livre.
- Considere a culinária e as porções típicas do Brasil (ex.: arroz branco cozido, feijão carioca, pão francês, cuscuz, tapioca, açaí).
- Separe a refeição em itens individuais, com nomes curtos em português.
- Estime as gramas de cada item. Se o usuário informar quantidade ou medida caseira (ex.: "2 colheres de arroz", "1 concha de feijão"), converta para gramas.
- Use valores nutricionais de referência para o alimento no estado em que é consumido (cozido, frito etc.).
- kcal, proteina, carbo e gordura são para a quantidade estimada do item, em kcal e gramas, com no máximo 1 casa decimal.
- Se a imagem ou o texto não contiver comida ou bebida, retorne eh_comida = false e itens vazio.
- Se houver incerteza relevante (ex.: molho não identificado), faça a melhor estimativa e explique em observacao, em até 1 frase.''';

  static String textMessage(String description) =>
      'Refeição descrita pelo usuário: "$description"';

  static const String photoMessage =
      'Estime os alimentos desta foto de refeição.';

  static const Map<String, Object> tool = {
    'name': toolName,
    'description': 'Registra a estimativa nutricional da refeição.',
    // O modelo não aceita forçar a ferramenta (`tool_choice` "tool"); o
    // prompt manda chamá-la e `strict` garante que o input siga o schema.
    'strict': true,
    'input_schema': {
      'type': 'object',
      'properties': {
        'eh_comida': {'type': 'boolean'},
        'itens': {
          'type': 'array',
          'items': {
            'type': 'object',
            'properties': {
              'nome': {'type': 'string'},
              'gramas': {'type': 'number'},
              'kcal': {'type': 'number'},
              'proteina': {'type': 'number'},
              'carbo': {'type': 'number'},
              'gordura': {'type': 'number'},
            },
            'required': [
              'nome',
              'gramas',
              'kcal',
              'proteina',
              'carbo',
              'gordura',
            ],
            'additionalProperties': false,
          },
        },
        'observacao': {'type': 'string'},
      },
      'required': ['eh_comida', 'itens'],
      'additionalProperties': false,
    },
  };
}
