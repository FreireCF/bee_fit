import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/mock_data.dart';
import '../models/muscle_group_model.dart';

class ExerciseListScreen extends StatelessWidget {
  const ExerciseListScreen({super.key, required this.group});

  final MuscleGroup group;

  @override
  Widget build(BuildContext context) {
    final exercises = exerciciosPorGrupo[group.name] ?? const [];

    return Scaffold(
      // O AppBar mostra a seta de voltar sozinho (equivale a Navigator.pop).
      appBar: AppBar(title: Text(group.name)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final e = exercises[i];
          return Card.outlined(
            child: ListTile(
              leading: SizedBox(
                width: 40,
                child: SvgPicture.asset(group.iconPath),
              ),
              title: Text(e.name),
              subtitle: Text('${e.sets} séries · ${e.reps} reps'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
