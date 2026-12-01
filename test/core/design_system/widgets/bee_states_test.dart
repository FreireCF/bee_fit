import 'package:bee_fit/core/design_system/widgets/bee_button.dart';
import 'package:bee_fit/core/design_system/widgets/bee_empty_state.dart';
import 'package:bee_fit/core/design_system/widgets/bee_error_state.dart';
import 'package:bee_fit/core/design_system/widgets/bee_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  group('BeeLoading', () {
    testWidgets('mostra o indicador', (tester) async {
      await pumpBee(tester, const BeeLoading());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('mostra a mensagem opcional', (tester) async {
      await pumpBee(
        tester,
        const BeeLoading(message: 'Analisando sua refeição…'),
      );
      expect(find.text('Analisando sua refeição…'), findsOneWidget);
    });
  });

  group('BeeEmptyState', () {
    testWidgets('mostra ícone, título e mensagem, sem ação', (tester) async {
      await pumpBee(
        tester,
        const BeeEmptyState(
          icon: Icons.restaurant_rounded,
          title: 'Nenhuma refeição registrada neste dia',
          message: 'Que tal registrar agora?',
        ),
      );

      expect(find.byIcon(Icons.restaurant_rounded), findsOneWidget);
      expect(
        find.text('Nenhuma refeição registrada neste dia'),
        findsOneWidget,
      );
      expect(find.text('Que tal registrar agora?'), findsOneWidget);
      expect(find.byType(BeeButton), findsNothing);
    });

    testWidgets('mostra a ação quando há rótulo e callback', (tester) async {
      var taps = 0;
      await pumpBee(
        tester,
        BeeEmptyState(
          icon: Icons.fitness_center_rounded,
          title: 'Nenhum treino hoje',
          actionLabel: 'Registrar treino',
          onAction: () => taps++,
        ),
      );

      await tester.tap(find.text('Registrar treino'));
      expect(taps, 1);
    });
  });

  group('BeeErrorState', () {
    testWidgets('mostra a mensagem e chama onRetry', (tester) async {
      var retries = 0;
      await pumpBee(
        tester,
        BeeErrorState(message: 'Sem conexão.', onRetry: () => retries++),
      );

      expect(find.text('Sem conexão.'), findsOneWidget);
      await tester.tap(find.text('Tentar novamente'));
      expect(retries, 1);
    });
  });
}
