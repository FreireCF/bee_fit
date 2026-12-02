import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';

/// Abre o bottom sheet "Ver instruções" com os passos do catálogo.
Future<void> showInstructionsSheet(
  BuildContext context, {
  required String exerciseName,
  required List<String> steps,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (_) => InstructionsSheet(exerciseName: exerciseName, steps: steps),
  );
}

/// Passos numerados de execução do exercício (spec §4.3).
class InstructionsSheet extends StatelessWidget {
  const InstructionsSheet({
    super.key,
    required this.exerciseName,
    required this.steps,
  });

  final String exerciseName;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          0,
          AppSpacing.screenPadding,
          AppSpacing.screenPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exerciseName,
              style: AppTypography.headerTitle.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            for (var i = 0; i < steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppSizes.iconMd,
                      height: AppSizes.iconMd,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: AppTypography.badge.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Text(
                        steps[i],
                        style: AppTypography.body.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
