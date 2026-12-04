enum Sex { female, male }

enum ActivityLevel {
  sedentary(1.2),
  light(1.375),
  moderate(1.55),
  high(1.725),
  veryHigh(1.9);

  const ActivityLevel(this.factor);

  final double factor;
}

enum Goal { loseWeight, maintain, gainMass }
