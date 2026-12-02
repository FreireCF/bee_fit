import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/meal_item.dart';
import '../meal_labels.dart';
import '../providers/meal_form_controller.dart';

/// Card de resultado da T08 (spec §4.2): dica inicial, "Analisando…",
/// erro com saídas, ou os itens com o total e o lápis (T10).
class AnalysisResultCard extends StatelessWidget {
  const AnalysisResultCard({
    super.key,
    required this.status,
    required this.items,
    required this.onEditItems,
    required this.onAddManual,
    this.error,
    this.onRetry,
    this.note,
  });

  final AnalysisStatus status;
  final List<MealItem> items;
  final VoidCallback onEditItems;
  final VoidCallback onAddManual;
  final String? error;

  /// `null` quando repetir não resolve (ex.: chave não configurada).
  final VoidCallback? onRetry;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      child: AnimatedSize(
        duration: kThemeAnimationDuration,
        alignment: Alignment.topCenter,
        child: switch (status) {
          AnalysisStatus.loading => const _Loading(),
          AnalysisStatus.error => _Error(
            message: error ?? '',
            onRetry: onRetry,
            onAddManual: onAddManual,
          ),
          AnalysisStatus.idle when items.isEmpty => _Hint(
            onAddManual: onAddManual,
          ),
          AnalysisStatus.idle => _Items(
            items: items,
            note: note,
            onEdit: onEditItems,
          ),
        },
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        children: [
          const SizedBox.square(
            dimension: AppSizes.iconMd,
            child: CircularProgressIndicator(strokeWidth: AppSizes.borderThick),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Text(
              'Analisando sua refeição…',
              style: AppTypography.body.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.onAddManual});

  final VoidCallback onAddManual;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(
              Icons.auto_awesome_rounded,
              size: AppSizes.iconMd,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Text(
                'Descreva ou fotografe a refeição para a IA estimar as '
                'calorias.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        BeeButton(
          label: 'Adicionar item manualmente',
          icon: Icons.add_rounded,
          variant: BeeButtonVariant.text,
          onPressed: onAddManual,
        ),
      ],
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({
    required this.message,
    required this.onRetry,
    required this.onAddManual,
  });

  final String message;
  final VoidCallback? onRetry;
  final VoidCallback onAddManual;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          liveRegion: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                size: AppSizes.iconMd,
                color: AppColors.error,
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Text(
                  message,
                  style: AppTypography.body.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (onRetry != null) ...[
          BeeButton(
            label: 'Tentar novamente',
            icon: Icons.refresh_rounded,
            variant: BeeButtonVariant.secondary,
            onPressed: onRetry,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        BeeButton(
          label: 'Adicionar item manualmente',
          icon: Icons.add_rounded,
          variant: BeeButtonVariant.text,
          onPressed: onAddManual,
        ),
      ],
    );
  }
}

class _Items extends StatelessWidget {
  const _Items({required this.items, required this.note, required this.onEdit});

  final List<MealItem> items;
  final String? note;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final total = NutritionTotals.of(items);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Itens da refeição',
                style: AppTypography.sectionTitle.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            BeeIconButton(
              icon: Icons.edit_outlined,
              semanticLabel: 'Editar itens',
              onPressed: onEdit,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: AppSizes.thumbnailLg,
                  child: Text(
                    Formatters.grams(item.grams),
                    style: AppTypography.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    item.name,
                    style: AppTypography.body.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const Divider(height: AppSpacing.xl),
        Text(
          MealLabels.total(total.kcal),
          style: AppTypography.listTitle.copyWith(color: AppColors.textPrimary),
        ),
        Text(
          MealLabels.macros(total.protein, total.carbs, total.fat),
          style: AppTypography.cardSubtitle.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        if (note != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            note!,
            style: AppTypography.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}
