import 'package:flutter/material.dart';

import '../core/widgets/button_default.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onRegisterWorkout});

  final VoidCallback onRegisterWorkout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const consumed = 1600, goal = 2000;

    return Scaffold(
      appBar: AppBar(title: const Text('BeeFit')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card.outlined(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Calorias diárias', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: consumed / goal,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  const SizedBox(height: 8),
                  const Text('$consumed de $goal kcal'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 48,
            child: ButtonDefault(
              text: 'Registrar treino',
              onPressed: onRegisterWorkout,
            ),
          ),
        ],
      ),
    );
  }
}
