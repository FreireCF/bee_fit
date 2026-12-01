import 'package:flutter/material.dart';

import '../domain/profile_enums.dart';

/// Textos e ícones de interface dos enums do perfil (spec §4.1).
extension SexLabel on Sex {
  String get label => switch (this) {
    Sex.female => 'Feminino',
    Sex.male => 'Masculino',
  };
}

extension ActivityLevelLabel on ActivityLevel {
  String get label => switch (this) {
    ActivityLevel.sedentary => 'Sedentário',
    ActivityLevel.light => 'Leve',
    ActivityLevel.moderate => 'Moderado',
    ActivityLevel.high => 'Alto',
    ActivityLevel.veryHigh => 'Muito alto',
  };

  String get description => switch (this) {
    ActivityLevel.sedentary => 'Pouco ou nenhum exercício',
    ActivityLevel.light => '1–3 dias/semana',
    ActivityLevel.moderate => '3–5 dias/semana',
    ActivityLevel.high => '6–7 dias/semana',
    ActivityLevel.veryHigh => 'Treino intenso ou trabalho físico',
  };
}

extension GoalLabel on Goal {
  String get label => switch (this) {
    Goal.loseWeight => 'Emagrecer',
    Goal.maintain => 'Manter massa corporal',
    Goal.gainMass => 'Ganhar massa',
  };

  IconData get icon => switch (this) {
    Goal.loseWeight => Icons.trending_down_rounded,
    Goal.maintain => Icons.balance_rounded,
    Goal.gainMass => Icons.fitness_center_rounded,
  };
}
