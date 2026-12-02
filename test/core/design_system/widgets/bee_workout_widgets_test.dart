import 'package:bee_fit/core/design_system/tokens/tokens.dart';
import 'package:bee_fit/core/design_system/widgets/bee_badge.dart';
import 'package:bee_fit/core/design_system/widgets/bee_chip.dart';
import 'package:bee_fit/core/design_system/widgets/bee_section_header.dart';
import 'package:bee_fit/core/design_system/widgets/bee_segmented_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  group('BeeSegmentedProgress', () {
    testWidgets('verde, azul e cinza por estado + semântica', (tester) async {
      await pumpBee(
        tester,
        const SizedBox(
          width: 300,
          child: BeeSegmentedProgress(
            segments: [
              SegmentState.done,
              SegmentState.current,
              SegmentState.pending,
            ],
          ),
        ),
      );
      final colors = tester
          .widgetList<Container>(
            find.descendant(
              of: find.byType(BeeSegmentedProgress),
              matching: find.byType(Container),
            ),
          )
          .map((c) => (c.decoration! as BoxDecoration).color)
          .toList();
      expect(colors, [AppColors.success, AppColors.primary, AppColors.divider]);
      expect(find.bySemanticsLabel('1 de 3 concluídos'), findsOneWidget);
    });
  });

  group('BeeChip', () {
    testWidgets('tag só de leitura', (tester) async {
      await pumpBee(tester, const BeeChip(label: 'Peitoral'));
      expect(find.text('Peitoral'), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('selecionável: toque e cor primária', (tester) async {
      var taps = 0;
      await pumpBee(
        tester,
        BeeChip(label: 'Corrida', selected: true, onTap: () => taps++),
      );
      await tester.tap(find.text('Corrida'));
      expect(taps, 1);
      final text = tester.widget<Text>(find.text('Corrida'));
      expect(text.style!.color, AppColors.primary);
      expect(
        tester.getSize(find.byType(InkWell)).height,
        greaterThanOrEqualTo(AppSizes.minTouchTarget),
      );
    });
  });

  group('BeeBadge', () {
    testWidgets('amarelo com texto preto, ícone e rótulo acessível', (
      tester,
    ) async {
      await pumpBee(
        tester,
        const BeeBadge(
          label: '62,5 kg',
          icon: Icons.emoji_events_rounded,
          semanticLabel: 'Recorde: 62,5 kg',
        ),
      );
      final box = tester.widget<Container>(
        find.descendant(
          of: find.byType(BeeBadge),
          matching: find.byType(Container),
        ),
      );
      expect((box.decoration! as BoxDecoration).color, AppColors.highlight);
      expect(
        tester.widget<Text>(find.text('62,5 kg')).style!.color,
        AppColors.onHighlight,
      );
      expect(find.byIcon(Icons.emoji_events_rounded), findsOneWidget);
      expect(find.bySemanticsLabel('Recorde: 62,5 kg'), findsOneWidget);
    });
  });

  group('BeeSectionHeader', () {
    testWidgets('título e ação opcional', (tester) async {
      var taps = 0;
      await pumpBee(
        tester,
        BeeSectionHeader(
          title: 'Últimos treinos',
          actionLabel: 'Ver tudo',
          onAction: () => taps++,
        ),
      );
      expect(find.text('Últimos treinos'), findsOneWidget);
      await tester.tap(find.text('Ver tudo'));
      expect(taps, 1);
    });

    testWidgets('sem ação não mostra botão', (tester) async {
      await pumpBee(tester, const BeeSectionHeader(title: 'Peito'));
      expect(find.byType(TextButton), findsNothing);
    });
  });
}
