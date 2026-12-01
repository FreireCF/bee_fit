import 'package:bee_fit/core/design_system/widgets/bee_confirm_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

Future<bool?> _open(
  WidgetTester tester,
  Future<bool> Function(BuildContext) show,
) async {
  bool? result;
  await pumpBee(
    tester,
    Builder(
      builder: (context) => TextButton(
        onPressed: () async => result = await show(context),
        child: const Text('abrir'),
      ),
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
  return result;
}

void main() {
  testWidgets('confirmar retorna true', (tester) async {
    bool? result;
    await pumpBee(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => result = await showBeeConfirmDialog(
            context,
            title: 'Sair da conta?',
            message: 'Mensagem',
            confirmLabel: 'Sair',
          ),
          child: const Text('abrir'),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Sair da conta?'), findsOneWidget);
    expect(find.text('Mensagem'), findsOneWidget);
    await tester.tap(find.text('Sair'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('cancelar e tocar fora retornam false', (tester) async {
    bool? result;
    await pumpBee(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => result = await showBeeConfirmDialog(
            context,
            title: 'T',
            message: 'M',
            confirmLabel: 'OK',
          ),
          child: const Text('abrir'),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(result, isFalse);

    result = null;
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('diálogo de descarte usa os textos da spec §6', (tester) async {
    await _open(
      tester,
      (context) => showBeeDiscardDialog(context, title: 'Descartar cadastro?'),
    );
    expect(find.text('Descartar cadastro?'), findsOneWidget);
    expect(find.text(kBeeDiscardMessage), findsOneWidget);
    expect(find.text('Continuar editando'), findsOneWidget);
    expect(find.text('Descartar'), findsOneWidget);
  });
}
