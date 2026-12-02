import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/catalog.dart';
import '../workout_labels.dart';
import 'exercise_thumbnail.dart';

/// Abre a T15 e devolve o exercício escolhido (ou `null`).
Future<Exercise?> showAddExerciseSheet(
  BuildContext context, {
  required Catalog catalog,
  required List<Exercise> available,
}) {
  return showModalBottomSheet<Exercise>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (context) =>
        AddExerciseSheet(catalog: catalog, available: available),
  );
}

/// T15: exercícios dos grupos da sessão que ainda não estão nela.
class AddExerciseSheet extends StatelessWidget {
  const AddExerciseSheet({
    super.key,
    required this.catalog,
    required this.available,
  });

  final Catalog catalog;
  final List<Exercise> available;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.75,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              child: Text(
                'Adicionar exercício',
                style: AppTypography.headerTitle.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (available.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.xxxl),
                child: BeeEmptyState(
                  icon: Icons.checklist_rounded,
                  title: 'Todos os exercícios destes grupos já estão no treino',
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    0,
                    AppSpacing.screenPadding,
                    AppSpacing.screenPadding,
                  ),
                  itemCount: available.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, i) {
                    final exercise = available[i];
                    final group = catalog.groupById(exercise.groupId);
                    return BeeCard(
                      onTap: () => Navigator.of(context).pop(exercise),
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          ExerciseThumbnail(groupIcon: group?.iconAsset),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  exercise.name,
                                  style: AppTypography.listTitle.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${group?.name ?? ''} · '
                                  '${WorkoutLabels.prescription(exercise)}',
                                  style: AppTypography.cardSubtitle.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.add_circle_outline_rounded,
                            size: AppSizes.iconMd,
                            color: AppColors.success,
                            semanticLabel: 'Adicionar',
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
