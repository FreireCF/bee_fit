/// Marcos de sequência exibidos no Perfil (spec §4.6).
enum StreakMilestone {
  beginner(7),
  consistent(30),
  legend(100);

  const StreakMilestone(this.days);

  /// Dias de sequência para conquistar o marco.
  final int days;
}

/// Situação de um marco para a sequência atual.
enum MilestoneStatus {
  /// `sequência ≥ marco`.
  achieved,

  /// Primeiro marco ainda não atingido.
  next,

  /// Os demais marcos não atingidos.
  locked,
}

/// Situação de cada marco, na ordem de [StreakMilestone.values].
Map<StreakMilestone, MilestoneStatus> milestoneStatuses(int streak) {
  final result = <StreakMilestone, MilestoneStatus>{};
  var nextFound = false;
  for (final m in StreakMilestone.values) {
    if (streak >= m.days) {
      result[m] = MilestoneStatus.achieved;
    } else if (!nextFound) {
      result[m] = MilestoneStatus.next;
      nextFound = true;
    } else {
      result[m] = MilestoneStatus.locked;
    }
  }
  return result;
}
