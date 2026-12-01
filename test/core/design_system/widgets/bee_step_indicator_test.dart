import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_step_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('pinta os passos feitos e anuncia "Passo X de Y"', (
    tester,
  ) async {
    await pumpBee(
      tester,
      const SizedBox(width: 300, child: BeeStepIndicator(total: 3, current: 2)),
    );

    final colors = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(BeeStepIndicator),
            matching: find.byType(Container),
          ),
        )
        .map((c) => (c.decoration! as BoxDecoration).color)
        .toList();

    expect(colors, [AppColors.primary, AppColors.primary, AppColors.divider]);
    expect(find.bySemanticsLabel('Passo 2 de 3'), findsOneWidget);
  });
}
