import 'package:bee_fit/core/design_system/widgets/bee_screen_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra título, subtítulo e trailing', (tester) async {
    await pumpBee(
      tester,
      const BeeScreenTitle(
        title: 'Treinos',
        subtitle: 'Escolha os grupos musculares de hoje',
        trailing: Icon(Icons.local_fire_department_rounded),
      ),
    );

    expect(find.text('Treinos'), findsOneWidget);
    expect(find.text('Escolha os grupos musculares de hoje'), findsOneWidget);
    expect(find.byIcon(Icons.local_fire_department_rounded), findsOneWidget);
  });

  testWidgets('sem subtítulo nem trailing', (tester) async {
    await pumpBee(tester, const BeeScreenTitle(title: 'Seu perfil'));
    expect(find.text('Seu perfil'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
