/// Sexo biológico usado na fórmula de Mifflin-St Jeor (spec §4.1).
enum Sex { female, male }

/// Nível de atividade física e o fator do gasto energético (spec §4.1).
enum ActivityLevel {
  sedentary(1.2),
  light(1.375),
  moderate(1.55),
  high(1.725),
  veryHigh(1.9);

  const ActivityLevel(this.factor);

  final double factor;
}

/// Objetivo do usuário (spec §4.1).
enum Goal { loseWeight, maintain, gainMass }
