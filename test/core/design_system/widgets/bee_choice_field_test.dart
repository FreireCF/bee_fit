import 'package:bee_fit/core/design_system/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra o rótulo, valida e repassa a escolha', (tester) async {
    final formKey = GlobalKey<FormState>();
    String? chosen;
    await pumpBee(
      tester,
      Form(
        key: formKey,
        child: BeeChoiceField<String>(
          label: 'Modalidade',
          value: null,
          requiredMessage: 'Selecione a modalidade.',
          onChanged: (v) => chosen = v,
          selector: (value, onSelect) => BeeChip(
            label: 'Corrida',
            selected: value == 'corrida',
            onTap: () => onSelect('corrida'),
          ),
        ),
      ),
    );

    expect(find.text('Modalidade'), findsOneWidget);
    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Selecione a modalidade.'), findsOneWidget);

    await tester.tap(find.text('Corrida'));
    await tester.pump();
    expect(chosen, 'corrida');
    expect(formKey.currentState!.validate(), isTrue);
    await tester.pump();
    expect(find.text('Selecione a modalidade.'), findsNothing);
  });
}
