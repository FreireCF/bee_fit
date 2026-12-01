import 'package:bee_fit/core/design_system/widgets/bee_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra rótulo, dica e sufixo', (tester) async {
    await pumpBee(
      tester,
      BeeTextField(
        label: 'Peso',
        hint: '72,5',
        suffixText: 'kg',
        controller: TextEditingController(),
      ),
    );
    expect(find.text('Peso'), findsOneWidget);
    expect(find.text('72,5'), findsOneWidget);
    expect(find.text('kg'), findsOneWidget);
  });

  testWidgets('obscure oculta o texto e o olho alterna', (tester) async {
    await pumpBee(
      tester,
      BeeTextField(
        label: 'Senha',
        obscure: true,
        controller: TextEditingController(text: '12345678'),
      ),
    );
    EditableText editable() => tester.widget(find.byType(EditableText));

    expect(editable().obscureText, isTrue);
    await tester.tap(find.bySemanticsLabel('Mostrar senha'));
    await tester.pump();
    expect(editable().obscureText, isFalse);
    expect(find.bySemanticsLabel('Ocultar senha'), findsOneWidget);
  });

  testWidgets('mostra o erro do validator', (tester) async {
    final key = GlobalKey<FormState>();
    await pumpBee(
      tester,
      Form(
        key: key,
        child: BeeTextField(
          label: 'E-mail',
          controller: TextEditingController(),
          validator: (v) => 'Informe seu e-mail.',
        ),
      ),
    );
    key.currentState!.validate();
    await tester.pump();
    expect(find.text('Informe seu e-mail.'), findsOneWidget);
  });

  testWidgets('errorText externo aparece sem validar', (tester) async {
    await pumpBee(
      tester,
      Form(
        child: BeeTextField(
          label: 'E-mail',
          controller: TextEditingController(),
          errorText: 'Este e-mail já está em uso.',
        ),
      ),
    );
    expect(find.text('Este e-mail já está em uso.'), findsOneWidget);
  });
}
