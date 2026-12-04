import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/meal_type.dart';
import '../meal_labels.dart';

class MealTypeSelector extends StatelessWidget {
  const MealTypeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final MealType selected;
  final ValueChanged<MealType> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final type in MealType.values) ...[
              if (type != MealType.values.first)
                const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: MediaQuery.textScalerOf(context)
                    .scale(AppSizes.mealTypeCard),
                child: BeeOptionCard(
                  title: MealLabels.types[type]!,
                  icon: MealLabels.typeIcons[type],
                  selected: type == selected,
                  onTap: () => onChanged(type),
                  direction: Axis.vertical,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
