import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

Material _material(WidgetTester tester) => tester.widget<Material>(
  find.descendant(of: find.byType(BeeCard), matching: find.byType(Material)),
);

void main() {
  testWidgets('mostra o filho e chama onTap', (tester) async {
    var taps = 0;
    await pumpBee(
      tester,
      BeeCard(onTap: () => taps++, child: const Text('Conteúdo')),
    );

    expect(find.text('Conteúdo'), findsOneWidget);
    await tester.tap(find.text('Conteúdo'));
    expect(taps, 1);
  });

  testWidgets('padrão: fundo surface e borda border', (tester) async {
    await pumpBee(tester, const BeeCard(child: Text('x')));
    final material = _material(tester);
    final shape = material.shape! as RoundedRectangleBorder;

    expect(material.color, AppColors.surface);
    expect(shape.side.color, AppColors.border);
    expect(shape.borderRadius, AppRadius.lgAll);
  });

  testWidgets('selected: fundo primarySoft e borda primária', (tester) async {
    await pumpBee(tester, const BeeCard(selected: true, child: Text('x')));
    final material = _material(tester);
    final shape = material.shape! as RoundedRectangleBorder;

    expect(material.color, AppColors.primarySoft);
    expect(shape.side.color, AppColors.primary);
  });

  testWidgets('color personalizada (token)', (tester) async {
    await pumpBee(
      tester,
      const BeeCard(color: AppColors.surfaceMuted, child: Text('x')),
    );
    expect(_material(tester).color, AppColors.surfaceMuted);
  });
}
