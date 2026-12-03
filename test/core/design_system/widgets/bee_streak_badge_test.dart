import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_streak_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  group('BeeStreakBadge', () {
    testWidgets('fogo + número em fundo amarelo', (tester) async {
      await pumpBee(tester, const BeeStreakBadge(days: 12));

      expect(find.text('12'), findsOneWidget);
      expect(find.byIcon(Icons.local_fire_department_rounded), findsOneWidget);
      final box = tester.widget<Container>(
        find.descendant(
          of: find.byType(BeeStreakBadge),
          matching: find.byType(Container),
        ),
      );
      expect((box.decoration! as BoxDecoration).color, AppColors.highlight);
    });

    testWidgets('semântica no singular e no plural', (tester) async {
      await pumpBee(tester, const BeeStreakBadge(days: 1));
      expect(find.bySemanticsLabel('Sequência de 1 dia'), findsOneWidget);

      await pumpBee(tester, const BeeStreakBadge(days: 0));
      expect(find.bySemanticsLabel('Sequência de 0 dias'), findsOneWidget);
    });
  });
}
