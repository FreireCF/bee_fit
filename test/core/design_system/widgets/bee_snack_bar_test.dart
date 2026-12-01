import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

Future<void> _show(
  WidgetTester tester,
  BeeSnackBarType type, {
  VoidCallback? onAction,
}) async {
  await pumpBee(
    tester,
    Builder(
      builder: (context) => TextButton(
        onPressed: () => showBeeSnackBar(
          context,
          'Mensagem',
          type: type,
          actionLabel: onAction == null ? null : 'Desfazer',
          onAction: onAction,
        ),
        child: const Text('mostrar'),
      ),
    ),
  );
  await tester.tap(find.text('mostrar'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('cada tipo tem ícone próprio', (tester) async {
    await _show(tester, BeeSnackBarType.success);
    expect(find.text('Mensagem'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline_rounded), findsOneWidget);

    await _show(tester, BeeSnackBarType.info);
    expect(find.byIcon(Icons.info_outline_rounded), findsOneWidget);
  });

  testWidgets('erro usa fundo error', (tester) async {
    await _show(tester, BeeSnackBarType.error);
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
    expect(
      tester.widget<SnackBar>(find.byType(SnackBar)).backgroundColor,
      AppColors.error,
    );
  });

  testWidgets('ação opcional', (tester) async {
    var taps = 0;
    await _show(tester, BeeSnackBarType.info, onAction: () => taps++);
    await tester.tap(find.text('Desfazer'));
    expect(taps, 1);
  });
}
