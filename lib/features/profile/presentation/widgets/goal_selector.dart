import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_option_card.dart';
import '../../domain/profile_enums.dart';
import '../profile_labels.dart';

class GoalSelector extends StatelessWidget {
  const GoalSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Goal? selected;
  final ValueChanged<Goal> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final goal in Goal.values) ...[
          if (goal != Goal.values.first) const SizedBox(height: AppSpacing.sm),
          BeeOptionCard(
            title: goal.label,
            icon: goal.icon,
            selected: goal == selected,
            onTap: () => onChanged(goal),
          ),
        ],
      ],
    );
  }
}
