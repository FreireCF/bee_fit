import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('placeholder textual na cor primária', (tester) async {
    await pumpBee(tester, const BeeLogo());

    final text = tester.widget<Text>(find.text('BeeFit'));
    expect(text.style?.color, AppColors.primary);
    expect(text.style?.fontSize, AppTypography.appTitle.fontSize);
    expect(find.bySemanticsLabel('BeeFit'), findsOneWidget);
  });

  testWidgets('respeita o tamanho informado', (tester) async {
    await pumpBee(tester, const BeeLogo(size: 48));
    expect(tester.widget<Text>(find.text('BeeFit')).style?.fontSize, 48);
  });
}
