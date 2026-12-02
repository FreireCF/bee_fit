import 'package:bee_fit/core/design_system/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra rótulo, valor e erro; tocar abre o seletor', (
    tester,
  ) async {
    var taps = 0;
    await pumpBee(
      tester,
      BeePickerField(
        label: 'Data',
        value: '28/09/2026',
        icon: Icons.calendar_today_outlined,
        errorText: 'A data e a hora não podem estar no futuro.',
        onTap: () => taps++,
      ),
    );

    expect(find.text('Data'), findsOneWidget);
    expect(find.text('28/09/2026'), findsOneWidget);
    expect(
      find.text('A data e a hora não podem estar no futuro.'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Data: 28/09/2026'), findsOneWidget);

    await tester.tap(find.text('28/09/2026'));
    expect(taps, 1);
  });
}
