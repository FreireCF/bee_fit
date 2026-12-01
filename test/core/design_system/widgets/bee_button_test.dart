import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra o rótulo e chama onPressed ao tocar', (tester) async {
    var taps = 0;
    await pumpBee(tester, BeeButton(label: 'Entrar', onPressed: () => taps++));

    expect(find.text('Entrar'), findsOneWidget);
    await tester.tap(find.byType(BeeButton));
    expect(taps, 1);
  });

  testWidgets('tem altura mínima de 54', (tester) async {
    await pumpBee(tester, BeeButton(label: 'Entrar', onPressed: () {}));
    expect(
      tester.getSize(find.byType(BeeButton)).height,
      greaterThanOrEqualTo(AppSizes.buttonHeight),
    );
  });

  testWidgets('desabilitado quando onPressed é null', (tester) async {
    await pumpBee(tester, const BeeButton(label: 'Entrar', onPressed: null));

    final ink = tester.widget<InkWell>(
      find.descendant(
        of: find.byType(BeeButton),
        matching: find.byType(InkWell),
      ),
    );
    expect(ink.onTap, isNull);
  });

  testWidgets('loading mostra indicador, esconde o rótulo e ignora toques', (
    tester,
  ) async {
    var taps = 0;
    await pumpBee(
      tester,
      BeeButton(label: 'Salvar', loading: true, onPressed: () => taps++),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Salvar'), findsNothing);
    await tester.tap(find.byType(BeeButton));
    expect(taps, 0);
  });

  testWidgets('mostra o ícone quando informado', (tester) async {
    await pumpBee(
      tester,
      BeeButton(
        label: 'Iniciar treino',
        icon: Icons.fitness_center_rounded,
        onPressed: () {},
      ),
    );
    expect(find.byIcon(Icons.fitness_center_rounded), findsOneWidget);
  });

  testWidgets('expand: false não ocupa toda a largura', (tester) async {
    await pumpBee(
      tester,
      BeeButton(label: 'Ok', expand: false, onPressed: () {}),
    );
    final screenWidth =
        tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(tester.getSize(find.byType(BeeButton)).width, lessThan(screenWidth));
  });

  for (final variant in BeeButtonVariant.values) {
    testWidgets('renderiza a variante ${variant.name}', (tester) async {
      await pumpBee(
        tester,
        BeeButton(label: variant.name, variant: variant, onPressed: () {}),
      );
      expect(find.text(variant.name), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('variante primary usa a cor primária', (tester) async {
    await pumpBee(tester, BeeButton(label: 'A', onPressed: () {}));
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byType(BeeButton),
        matching: find.byType(Material),
      ),
    );
    expect(material.color, AppColors.primary);
  });

  testWidgets('variante destructive usa a cor de erro no texto', (
    tester,
  ) async {
    await pumpBee(
      tester,
      BeeButton(
        label: 'Excluir',
        variant: BeeButtonVariant.destructive,
        onPressed: () {},
      ),
    );
    final text = tester.widget<Text>(find.text('Excluir'));
    expect(text.style?.color, AppColors.error);
  });
}
