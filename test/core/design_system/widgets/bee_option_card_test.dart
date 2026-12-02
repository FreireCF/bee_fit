import 'package:bee_fit/core/design_system/widgets/bee_card.dart';
import 'package:bee_fit/core/design_system/widgets/bee_option_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra título, subtítulo, ícone e chama onTap', (tester) async {
    var taps = 0;
    await pumpBee(
      tester,
      BeeOptionCard(
        title: 'Leve',
        subtitle: '1–3 dias/semana',
        icon: Icons.directions_walk,
        selected: false,
        onTap: () => taps++,
      ),
    );

    expect(find.text('Leve'), findsOneWidget);
    expect(find.text('1–3 dias/semana'), findsOneWidget);
    expect(find.byIcon(Icons.directions_walk), findsOneWidget);
    await tester.tap(find.text('Leve'));
    expect(taps, 1);
  });

  testWidgets('seleção aparece no rádio (não só na cor) e no BeeCard', (
    tester,
  ) async {
    await pumpBee(
      tester,
      BeeOptionCard(title: 'Emagrecer', selected: true, onTap: () {}),
    );
    expect(find.byIcon(Icons.radio_button_checked_rounded), findsOneWidget);
    expect(tester.widget<BeeCard>(find.byType(BeeCard)).selected, isTrue);

    await pumpBee(
      tester,
      BeeOptionCard(title: 'Emagrecer', selected: false, onTap: () {}),
    );
    expect(find.byIcon(Icons.radio_button_unchecked_rounded), findsOneWidget);
  });

  testWidgets('vertical: ícone e título, sem rádio; seleção no BeeCard', (
    tester,
  ) async {
    var taps = 0;
    await pumpBee(
      tester,
      SizedBox(
        width: 96,
        child: BeeOptionCard(
          title: 'Café da manhã',
          icon: Icons.free_breakfast_rounded,
          selected: true,
          direction: Axis.vertical,
          onTap: () => taps++,
        ),
      ),
    );
    expect(find.byIcon(Icons.free_breakfast_rounded), findsOneWidget);
    expect(find.byIcon(Icons.radio_button_checked_rounded), findsNothing);
    expect(tester.widget<BeeCard>(find.byType(BeeCard)).selected, isTrue);
    await tester.tap(find.text('Café da manhã'));
    expect(taps, 1);
    expect(tester.takeException(), isNull);
  });
}
