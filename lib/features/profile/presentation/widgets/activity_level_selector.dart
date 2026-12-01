import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_option_card.dart';
import '../../domain/profile_enums.dart';
import '../profile_labels.dart';

/// Lista dos 5 níveis de atividade (spec §4.1).
class ActivityLevelSelector extends StatelessWidget {
  const ActivityLevelSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ActivityLevel? selected;
  final ValueChanged<ActivityLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final level in ActivityLevel.values) ...[
          if (level != ActivityLevel.values.first)
            const SizedBox(height: AppSpacing.sm),
          BeeOptionCard(
            title: level.label,
            subtitle: level.description,
            selected: level == selected,
            onTap: () => onChanged(level),
          ),
        ],
      ],
    );
  }
}
