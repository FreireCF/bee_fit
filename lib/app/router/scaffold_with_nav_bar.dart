import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/design_system/widgets/bee_bottom_nav.dart';

/// Shell das 4 abas, com a barra inferior e as regras de voltar (spec §6).
///
/// - Tocar na aba ativa volta para a raiz dela.
/// - Voltar do Android na raiz de Refeições, Treinos ou Perfil → Início.
/// - Voltar do Android na raiz de Início → fecha o app.
class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  static const int homeBranch = 0;

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final atHome = navigationShell.currentIndex == homeBranch;

    return PopScope(
      canPop: atHome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) navigationShell.goBranch(homeBranch);
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: BeeBottomNav(
          currentIndex: navigationShell.currentIndex,
          onTap: _onTap,
        ),
      ),
    );
  }
}
