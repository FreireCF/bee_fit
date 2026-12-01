import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('chama onPressed e expõe o rótulo semântico', (tester) async {
    var taps = 0;
    await pumpBee(
      tester,
      BeeIconButton(
        icon: Icons.chevron_left_rounded,
        semanticLabel: 'Voltar',
        onPressed: () => taps++,
      ),
    );

    final handle = tester.ensureSemantics();
    expect(
      tester.getSemantics(find.bySemanticsLabel('Voltar')),
      matchesSemantics(
        label: 'Voltar',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
    await tester.tap(find.byType(BeeIconButton));
    expect(taps, 1);
  });

  testWidgets('área de toque tem no mínimo 44 px', (tester) async {
    await pumpBee(
      tester,
      BeeIconButton(
        icon: Icons.close_rounded,
        semanticLabel: 'Fechar',
        size: 32,
        onPressed: () {},
      ),
    );
    final size = tester.getSize(find.byType(BeeIconButton));
    expect(size.width, greaterThanOrEqualTo(AppSizes.minTouchTarget));
    expect(size.height, greaterThanOrEqualTo(AppSizes.minTouchTarget));
  });
}
