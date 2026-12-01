import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_segmented_control.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra as opções e avisa a escolha', (tester) async {
    String? chosen;
    await pumpBee(
      tester,
      SizedBox(
        width: 300,
        child: BeeSegmentedControl<String>(
          options: const {'f': 'Feminino', 'm': 'Masculino'},
          selected: null,
          onChanged: (v) => chosen = v,
        ),
      ),
    );

    expect(find.text('Feminino'), findsOneWidget);
    await tester.tap(find.text('Masculino'));
    expect(chosen, 'm');
  });

  testWidgets('opção selecionada: semântica selected e texto ativo', (
    tester,
  ) async {
    await pumpBee(
      tester,
      SizedBox(
        width: 300,
        child: BeeSegmentedControl<String>(
          options: const {'f': 'Feminino', 'm': 'Masculino'},
          selected: 'f',
          onChanged: (_) {},
        ),
      ),
    );

    expect(
      tester.getSemantics(find.text('Feminino')),
      matchesSemantics(
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        hasTapAction: true,
        isInMutuallyExclusiveGroup: true,
        label: 'Feminino',
      ),
    );
    final active = tester.widget<Text>(find.text('Feminino'));
    expect(
      active.style!.fontWeight,
      AppTypography.segmentLabelActive.fontWeight,
    );
  });

  testWidgets('altura do tamanho normal e área de toque mínima', (
    tester,
  ) async {
    await pumpBee(
      tester,
      SizedBox(
        width: 300,
        child: BeeSegmentedControl<int>(
          options: const {1: 'A', 2: 'B'},
          selected: 1,
          size: BeeSegmentedSize.compact,
          onChanged: (_) {},
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(BeeSegmentedControl<int>)).height,
      greaterThanOrEqualTo(AppSizes.minTouchTarget),
    );
  });
}
