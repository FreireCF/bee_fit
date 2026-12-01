import '../models/exercise_model.dart';
import '../models/muscle_group_model.dart';

// Dados fixos só para a demonstração. Depois podem vir de um banco/API.
const grupos = [
  MuscleGroup(
    name: 'Peito',
    exerciseCount: 3,
    iconPath: 'assets/icons/peito.svg',
  ),
  MuscleGroup(
    name: 'Costas',
    exerciseCount: 3,
    iconPath: 'assets/icons/costas.svg',
  ),
  MuscleGroup(
    name: 'Pernas',
    exerciseCount: 3,
    iconPath: 'assets/icons/pernas.svg',
  ),
  MuscleGroup(
    name: 'Ombros',
    exerciseCount: 2,
    iconPath: 'assets/icons/ombros.svg',
  ),
  MuscleGroup(
    name: 'Bíceps',
    exerciseCount: 2,
    iconPath: 'assets/icons/biceps.svg',
  ),
  MuscleGroup(
    name: 'Tríceps',
    exerciseCount: 1,
    iconPath: 'assets/icons/triceps.svg',
  ),
];

const exerciciosPorGrupo = <String, List<Exercise>>{
  'Peito': [
    Exercise(name: 'Supino reto', sets: 4, reps: '8-10'),
    Exercise(name: 'Supino inclinado', sets: 3, reps: '10-12'),
    Exercise(name: 'Crucifixo', sets: 3, reps: '12'),
  ],
  'Costas': [
    Exercise(name: 'Puxada frontal', sets: 4, reps: '10'),
    Exercise(name: 'Remada curvada', sets: 4, reps: '8-10'),
    Exercise(name: 'Remada baixa', sets: 3, reps: '12'),
  ],
  'Pernas': [
    Exercise(name: 'Agachamento livre', sets: 4, reps: '8'),
    Exercise(name: 'Leg press', sets: 4, reps: '10-12'),
    Exercise(name: 'Cadeira extensora', sets: 3, reps: '12'),
  ],
  'Ombros': [
    Exercise(name: 'Desenvolvimento', sets: 4, reps: '10'),
    Exercise(name: 'Elevação lateral', sets: 3, reps: '12-15'),
  ],
  'Bíceps': [
    Exercise(name: 'Rosca direta', sets: 3, reps: '10'),
    Exercise(name: 'Rosca martelo', sets: 3, reps: '12'),
  ],
  'Tríceps': [Exercise(name: 'Tríceps corda', sets: 3, reps: '12')],
};
