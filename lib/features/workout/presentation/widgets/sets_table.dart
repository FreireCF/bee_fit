import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_card.dart';
import '../../domain/active_session.dart';
import '../../domain/workout_session.dart';
import 'set_row.dart';

/// Tabela de séries da T14 (spec §4.3, decisão P12): cabeçalho, linhas e
/// "Adicionar série". Séries não feitas podem ser removidas deslizando,
/// desde que reste pelo menos uma.
class SetsTable extends StatelessWidget {
  const SetsTable({
    super.key,
    required this.exerciseId,
    required this.sets,
    required this.previousOf,
    required this.canRemove,
    required this.onRepsChanged,
    required this.onWeightChanged,
    required this.onToggle,
    required this.onRemove,
    required this.onAddSet,
  });

  final String exerciseId;
  final List<ActiveSet> sets;
  final SetEntry? Function(int index) previousOf;
  final bool Function(int index) canRemove;
  final void Function(int index, int? reps) onRepsChanged;
  final void Function(int index, double? weightKg) onWeightChanged;
  final void Function(int index) onToggle;
  final void Function(int index) onRemove;
  final VoidCallback onAddSet;

  @override
  Widget build(BuildContext context) {
    final current = sets.indexWhere((s) => !s.done);

    return BeeCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        children: [
          const _Header(),
          for (var i = 0; i < sets.length; i++)
            Dismissible(
              // A chave muda quando o número de linhas muda, para a linha
              // removida nunca continuar na árvore com a mesma chave.
              key: ValueKey('$exerciseId-$i-${sets.length}'),
              direction: canRemove(i)
                  ? DismissDirection.endToStart
                  : DismissDirection.none,
              onDismissed: (_) => onRemove(i),
              background: const _RemoveBackground(),
              child: SetRow(
                key: ValueKey('row-$exerciseId-$i-${sets.length}'),
                index: i,
                set: sets[i],
                previous: previousOf(i),
                isCurrent: i == current,
                onRepsChanged: (v) => onRepsChanged(i, v),
                onWeightChanged: (v) => onWeightChanged(i, v),
                onToggle: () => onToggle(i),
              ),
            ),
          TextButton.icon(
            onPressed: onAddSet,
            icon: const Icon(Icons.add_rounded, size: AppSizes.iconSm),
            label: const Text('Adicionar série'),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final style = AppTypography.tableHeader.copyWith(
      color: AppColors.textSecondary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          SizedBox(
            width: AppSizes.minTouchTarget,
            child: Text('Série', style: style, textAlign: TextAlign.center),
          ),
          Expanded(
            child: Text('Reps', style: style, textAlign: TextAlign.center),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'Carga (kg)',
              style: style,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: AppSizes.minTouchTarget + AppSpacing.sm),
        ],
      ),
    );
  }
}

class _RemoveBackground extends StatelessWidget {
  const _RemoveBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: AppSpacing.xl),
      decoration: const BoxDecoration(
        color: AppColors.error,
        borderRadius: AppRadius.mdAll,
      ),
      child: const Icon(
        Icons.delete_outline_rounded,
        size: AppSizes.iconMd,
        color: AppColors.onPrimary,
        semanticLabel: 'Remover série',
      ),
    );
  }
}
