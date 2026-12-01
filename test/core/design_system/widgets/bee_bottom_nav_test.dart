import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra as 4 abas', (tester) async {
    await pumpBee(tester, BeeBottomNav(currentIndex: 0, onTap: (_) {}));

    for (final label in ['Início', 'Refeições', 'Treinos', 'Perfil']) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('tocar numa aba informa o índice', (tester) async {
    int? tapped;
    await pumpBee(
      tester,
      BeeBottomNav(currentIndex: 0, onTap: (i) => tapped = i),
    );

    await tester.tap(find.text('Treinos'));
    expect(tapped, 2);
    await tester.tap(find.text('Perfil'));
    expect(tapped, 3);
  });

  testWidgets('aba ativa: ícone preenchido e cor primária', (tester) async {
    await pumpBee(tester, BeeBottomNav(currentIndex: 2, onTap: (_) {}));

    expect(find.byIcon(Icons.fitness_center_rounded), findsOneWidget);
    expect(find.byIcon(Icons.home_outlined), findsOneWidget);
    final label = tester.widget<Text>(find.text('Treinos'));
    expect(label.style?.color, AppColors.primary);
    final inactive = tester.widget<Text>(find.text('Início'));
    expect(inactive.style?.color, AppColors.textSecondary);
  });

  testWidgets('expõe o estado selecionado na semântica', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpBee(tester, BeeBottomNav(currentIndex: 1, onTap: (_) {}));

    expect(
      tester.getSemantics(find.bySemanticsLabel('Refeições')),
      matchesSemantics(
        label: 'Refeições',
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
