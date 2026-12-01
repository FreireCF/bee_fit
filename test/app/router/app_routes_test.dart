import 'package:bee_fit/app/router/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('exercise monta o path com o id', () {
    expect(
      AppRoutes.exercise('supino_reto'),
      '/treinos/sessao/exercicio/supino_reto',
    );
  });

  test('progressOf sem exercício não tem query', () {
    expect(AppRoutes.progressOf(), '/treinos/progresso');
    expect(
      AppRoutes.progressOf('remada'),
      '/treinos/progresso?exercicio=remada',
    );
  });

  test('progressHistoryOf leva o exercício na query', () {
    expect(
      AppRoutes.progressHistoryOf('remada'),
      '/treinos/progresso/historico?exercicio=remada',
    );
  });

  test('newMealWith formata a data em ISO aaaa-MM-dd', () {
    expect(AppRoutes.newMealWith(), '/refeicao/nova');
    expect(
      AppRoutes.newMealWith(mealType: 'almoco', date: DateTime(2026, 9, 3, 15)),
      '/refeicao/nova?tipo=almoco&data=2026-09-03',
    );
  });

  test('editMeal monta o path com o id', () {
    expect(AppRoutes.editMeal('abc'), '/refeicao/abc/editar');
  });
}
