import 'package:bee_fit/core/config/env.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sem --dart-define, a chave fica vazia e a IA indisponível', () {
    expect(Env.anthropicApiKey, isEmpty);
    expect(Env.hasAnthropicApiKey, isFalse);
  });
}
