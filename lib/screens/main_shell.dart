import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../routes/app_routes.dart';
import 'home_screen.dart';
import 'muscle_group_screen.dart';

/// Área logada: guarda a aba atual e mostra a barra de navegação inferior.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _goToTab(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeScreen(onRegisterWorkout: () => _goToTab(2)),
      const _PlaceholderTab(title: 'Refeições'),
      MuscleGroupsScreen(
        groups: grupos,
        // pushNamed com arguments: abre a lista passando o grupo tocado.
        onGroupTap: (g) =>
            Navigator.pushNamed(context, AppRoutes.exercises, arguments: g),
      ),
      const _PlaceholderTab(title: 'Perfil'),
    ];

    return Scaffold(
      // IndexedStack mantém o estado de cada aba ao trocar.
      body: IndexedStack(index: _index, children: tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goToTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_outlined),
            selectedIcon: Icon(Icons.restaurant),
            label: 'Refeições',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Treinos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Em construção')),
    );
  }
}
