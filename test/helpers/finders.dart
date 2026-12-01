import 'package:bee_fit/core/design_system/widgets/bee_text_field.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Campo editável do `BeeTextField` com o rótulo [label].
Finder fieldLabeled(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(BeeTextField)),
  matching: find.byType(EditableText),
);

/// Digita [text] no `BeeTextField` com o rótulo [label].
Future<void> fillField(WidgetTester tester, String label, String text) async {
  final field = fieldLabeled(label);
  await tester.ensureVisible(field);
  await tester.enterText(field, text);
  await tester.pump();
}

/// Rola até o texto [label] e toca nele.
Future<void> tapText(WidgetTester tester, String label) async {
  final finder = find.text(label).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Tela de celular pequena (360×640), a menor da spec §11.6.
void useSmallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 1920);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}
