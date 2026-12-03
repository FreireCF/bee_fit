import '../domain/streak_milestone.dart';

/// Textos de interface da sequência (spec §4.6).
abstract final class StreakLabels {
  /// "1 dia" · "12 dias".
  static String days(int n) => n == 1 ? '1 dia' : '$n dias';

  /// Unidade ao lado do número grande: "dia" · "dias".
  static String unit(int n) => n == 1 ? 'dia' : 'dias';

  static const Map<StreakMilestone, String> titles = {
    StreakMilestone.beginner: 'Iniciante',
    StreakMilestone.consistent: 'Consistente',
    StreakMilestone.legend: 'Lenda',
  };

  /// Rótulo à direita do marco: "Conquistado", "Próximo" ou o título.
  static String status(StreakMilestone milestone, MilestoneStatus status) =>
      switch (status) {
        MilestoneStatus.achieved => 'Conquistado',
        MilestoneStatus.next => 'Próximo',
        MilestoneStatus.locked => titles[milestone]!,
      };

  /// Frase sob o número.
  static String message(int streak) => streak == 0
      ? 'Registre uma refeição ou um treino para começar.'
      : 'um dia de cada vez, continue assim!';
}
