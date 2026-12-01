import 'package:bee_fit/core/design_system/widgets/bee_header.dart';
import 'package:bee_fit/core/design_system/widgets/bee_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('mostra título, subtítulo e trailing', (tester) async {
    await pumpBee(
      tester,
      BeeHeader(
        title: 'Supino reto',
        subtitle: 'Peito · exercício 2 de 5',
        onBack: () {},
        trailing: const Text('01:12'),
      ),
    );

    expect(find.text('Supino reto'), findsOneWidget);
    expect(find.text('Peito · exercício 2 de 5'), findsOneWidget);
    expect(find.text('01:12'), findsOneWidget);
  });

  testWidgets('onBack substitui o voltar padrão', (tester) async {
    var backs = 0;
    await pumpBee(tester, BeeHeader(title: 'T', onBack: () => backs++));

    await tester.tap(find.byType(BeeIconButton));
    expect(backs, 1);
  });

  testWidgets('showBack: false esconde o botão de voltar', (tester) async {
    await pumpBee(tester, const BeeHeader(title: 'T', showBack: false));
    expect(find.byType(BeeIconButton), findsNothing);
  });

  testWidgets('sem onBack, o voltar usa context.pop()', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('raiz')),
          routes: [
            GoRoute(
              path: 'filha',
              builder: (_, _) =>
                  const Scaffold(body: BeeHeader(title: 'Filha')),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.push('/filha');
    await tester.pumpAndSettle();
    expect(find.text('Filha'), findsOneWidget);

    await tester.tap(find.byType(BeeIconButton));
    await tester.pumpAndSettle();
    expect(find.text('raiz'), findsOneWidget);
  });
}
