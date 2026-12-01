import 'package:flutter/material.dart';

import '../models/muscle_group_model.dart';
import '../screens/exercise_list_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_shell.dart';

/// Nomes de todas as rotas do app num só lugar.
class AppRoutes {
  static const login = '/';
  static const home = '/home';
  static const exercises = '/exercises';

  /// Cria a tela de cada rota. Rotas que recebem dados leem `settings.arguments`.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const MainShell(),
          settings: settings,
        );
      case exercises:
        final group = settings.arguments as MuscleGroup;
        return MaterialPageRoute(
          builder: (_) => ExerciseListScreen(group: group),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Rota não encontrada'))),
        );
    }
  }
}
