enum StreakMilestone {
  beginner(7),
  consistent(30),
  legend(100);

  const StreakMilestone(this.days);

  final int days;
}

enum MilestoneStatus { achieved, next, locked }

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
