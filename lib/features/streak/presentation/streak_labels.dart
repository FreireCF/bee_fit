import '../domain/streak_milestone.dart';

abstract final class StreakLabels {
  static String days(int n) => n == 1 ? '1 dia' : '$n dias';

  static String unit(int n) => n == 1 ? 'dia' : 'dias';

  static const Map<StreakMilestone, String> titles = {
    StreakMilestone.beginner: 'Iniciante',
    StreakMilestone.consistent: 'Consistente',
    StreakMilestone.legend: 'Lenda',
  };

  static String status(StreakMilestone milestone, MilestoneStatus status) =>
      switch (status) {
        MilestoneStatus.achieved => 'Conquistado',
        MilestoneStatus.next => 'Próximo',
        MilestoneStatus.locked => titles[milestone]!,
      };

  static String message(int streak) => streak == 0
      ? 'Registre uma refeição ou um treino para começar.'
      : 'um dia de cada vez, continue assim!';
}
