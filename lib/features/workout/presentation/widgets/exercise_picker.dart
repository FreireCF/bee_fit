import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../domain/catalog.dart';

/// Seletor de exercício do Progresso (T18): mostra o exercício atual e,
/// ao tocar, abre a lista dos exercícios já treinados.
class ExercisePicker extends StatelessWidget {
  const ExercisePicker({
    super.key,
    required this.catalog,
    required this.selectedId,
    required this.exerciseIds,
    required this.onChanged,
  });

  final Catalog catalog;
  final String selectedId;

  /// Exercícios com ≥ 1 sessão finalizada.
  final List<String> exerciseIds;
  final ValueChanged<String> onChanged;

  Future<void> _open(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      builder: (context) => _ExerciseSheet(
        catalog: catalog,
        selectedId: selectedId,
        exerciseIds: exerciseIds,
      ),
    );
    if (picked != null && picked != selectedId) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final name = catalog.exerciseById(selectedId)?.name ?? selectedId;
    return Semantics(
      button: true,
      label: 'Exercício: $name. Trocar exercício',
      excludeSemantics: true,
      child: BeeCard(
        onTap: exerciseIds.isEmpty ? null : () => _open(context),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Container(
              width: AppSizes.optionIconBox,
              height: AppSizes.optionIconBox,
              decoration: const BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: AppRadius.smAll,
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: AppSizes.iconXs,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.listTitle.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (exerciseIds.isNotEmpty)
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: AppSizes.iconMd,
                color: AppColors.textSecondary,
              ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseSheet extends StatelessWidget {
  const _ExerciseSheet({
    required this.catalog,
    required this.selectedId,
    required this.exerciseIds,
  });

  final Catalog catalog;
  final String selectedId;
  final List<String> exerciseIds;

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
                'Escolha o exercício',
                style: AppTypography.headerTitle.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  0,
                  AppSpacing.screenPadding,
                  AppSpacing.screenPadding,
                ),
                itemCount: exerciseIds.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, i) {
                  final id = exerciseIds[i];
                  final exercise = catalog.exerciseById(id);
                  final group = exercise == null
                      ? null
                      : catalog.groupById(exercise.groupId);
                  final selected = id == selectedId;
                  return Semantics(
                    selected: selected,
                    child: BeeCard(
                      selected: selected,
                      onTap: () => Navigator.of(context).pop(id),
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  exercise?.name ?? id,
                                  style: AppTypography.listTitle.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                if (group != null)
                                  Text(
                                    group.name,
                                    style: AppTypography.cardSubtitle.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (selected)
                            const Icon(
                              Icons.check_rounded,
                              size: AppSizes.iconMd,
                              color: AppColors.primary,
                              semanticLabel: 'Selecionado',
                            ),
                        ],
                      ),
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
