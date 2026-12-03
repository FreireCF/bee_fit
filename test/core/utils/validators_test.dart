import 'package:bee_fit/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('nome', () {
    test('exige 2 caracteres após trim', () {
      expect(Validators.name(''), isNotNull);
      expect(Validators.name('  A  '), isNotNull);
      expect(Validators.name(' Al '), isNull);
    });
  });

  group('e-mail', () {
    test('obrigatório e com formato válido', () {
      expect(Validators.email(''), 'Informe seu e-mail.');
      expect(Validators.email('luis'), 'E-mail inválido.');
      expect(Validators.email('luis@email'), 'E-mail inválido.');
      expect(Validators.email(' luis@email.com '), isNull);
    });
  });

  group('senha', () {
    test('mínimo de 8 caracteres', () {
      expect(Validators.password(''), isNotNull);
      expect(Validators.password('1234567'), isNotNull);
      expect(Validators.password('12345678'), isNull);
    });

    test('confirmação igual à senha', () {
      final validate = Validators.confirmPassword('12345678');
      expect(validate(''), isNotNull);
      expect(validate('12345679'), 'As senhas não coincidem.');
      expect(validate('12345678'), isNull);
    });
  });

  group('idade (14 a 100)', () {
    test('limites', () {
      expect(Validators.age('13'), isNotNull);
      expect(Validators.age('14'), isNull);
      expect(Validators.age('100'), isNull);
      expect(Validators.age('101'), isNotNull);
      expect(Validators.age('28,5'), isNotNull);
      expect(Validators.age(''), isNotNull);
    });
  });

  group('peso (30 a 300, uma casa decimal)', () {
    test('limites', () {
      expect(Validators.weight('29,9'), isNotNull);
      expect(Validators.weight('30'), isNull);
      expect(Validators.weight('300'), isNull);
      expect(Validators.weight('300,1'), isNotNull);
    });

    test('aceita vírgula e ponto, com no máximo uma casa', () {
      expect(Validators.weight('72,5'), isNull);
      expect(Validators.weight('72.5'), isNull);
      expect(Validators.weight('72,55'), isNotNull);
      expect(Validators.weight('abc'), isNotNull);
    });

    test('parseDecimal', () {
      expect(Validators.parseDecimal('72,5'), 72.5);
      expect(Validators.parseDecimal(' 80 '), 80);
      expect(Validators.parseDecimal('7,25'), isNull);
    });
  });

  group('altura (120 a 230 cm, inteiro)', () {
    test('limites', () {
      expect(Validators.height('119'), isNotNull);
      expect(Validators.height('120'), isNull);
      expect(Validators.height('230'), isNull);
      expect(Validators.height('231'), isNotNull);
      expect(Validators.height('175,5'), isNotNull);
    });
  });

  group('meta manual (800 a 6000 kcal, inteiro)', () {
    test('limites', () {
      expect(Validators.manualCalorieGoal('799'), 'Entre 800 e 6.000 kcal.');
      expect(Validators.manualCalorieGoal('800'), isNull);
      expect(Validators.manualCalorieGoal('6000'), isNull);
      expect(Validators.manualCalorieGoal('6001'), isNotNull);
      expect(Validators.manualCalorieGoal(''), isNotNull);
    });
  });

  test('escolha obrigatória', () {
    expect(Validators.requiredChoice(null, 'Selecione.'), 'Selecione.');
    expect(Validators.requiredChoice(1, 'Selecione.'), isNull);
  });
}
