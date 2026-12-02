import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/formatters.dart';
import '../meal_labels.dart';
import '../providers/meal_form_controller.dart';
import 'manual_item_form.dart';

/// Abre a T10 sobre o formulário de [provider].
Future<void> showMealItemsSheet(
  BuildContext context,
  MealFormControllerProvider provider,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    // A folha desenha o próprio fundo (ver o Scaffold transparente abaixo).
    backgroundColor: AppColors.transparent,
    elevation: 0,
    showDragHandle: false,
    builder: (context) => MealItemsSheet(provider: provider),
  );
}

/// T10: itens da refeição. Gramas editáveis (recalcula kcal e macros),
/// lixeira com "Desfazer", item manual e "Concluir".
class MealItemsSheet extends ConsumerWidget {
  const MealItemsSheet({super.key, required this.provider});

  final MealFormControllerProvider provider;

  void _remove(BuildContext context, WidgetRef ref, int index) {
    final controller = ref.read(provider.notifier);
    final removed = controller.removeItem(index);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${removed.current.name} removido'),
        action: SnackBarAction(
          label: 'Desfazer',
          onPressed: () => controller.insertItem(index, removed),
        ),
      ),
    );
  }

  Future<void> _addManual(BuildContext context, WidgetRef ref) async {
    final item = await showManualItemSheet(context);
    if (item != null) ref.read(provider.notifier).addManualItem(item);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(provider).value?.items ?? const [];
    // Messenger próprio: a SnackBar de "Desfazer" aparece sobre a folha.
    return ScaffoldMessenger(
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: AppColors.transparent,
          body: Stack(
            children: [
              // Tocar fora da folha fecha, como numa folha comum.
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              SafeArea(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Material(
                    color: AppColors.surface,
                    borderRadius: AppRadius.sheetTop,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.screenPadding,
                              AppSpacing.xl,
                              AppSpacing.screenPadding,
                              AppSpacing.sm,
                            ),
                            child: Text(
                              'Itens da refeição',
                              style: AppTypography.headerTitle.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          Flexible(
                            child: items.isEmpty
                                ? const Padding(
                                    padding: EdgeInsets.all(AppSpacing.xl),
                                    child: BeeEmptyState(
                                      icon: Icons.restaurant_rounded,
                                      title: 'Nenhum item na refeição',
                                    ),
                                  )
                                : ListView.separated(
                                    shrinkWrap: true,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.screenPadding,
                                      vertical: AppSpacing.sm,
                                    ),
                                    itemCount: items.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: AppSpacing.sm),
                                    itemBuilder: (context, i) => _ItemRow(
                                      key: ObjectKey(items[i].original),
                                      item: items[i],
                                      onGrams: (g) => ref
                                          .read(provider.notifier)
                                          .setItemGrams(i, g),
                                      onRemove: () => _remove(context, ref, i),
                                    ),
                                  ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpacing.screenPadding,
                              AppSpacing.sm,
                              AppSpacing.screenPadding,
                              AppSpacing.xl,
                            ),
                            child: Column(
                              children: [
                                BeeButton(
                                  label: 'Adicionar item manualmente',
                                  icon: Icons.add_rounded,
                                  variant: BeeButtonVariant.secondary,
                                  onPressed: () => _addManual(context, ref),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                BeeButton(
                                  label: 'Concluir',
                                  onPressed: () => Navigator.of(context).pop(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemRow extends StatefulWidget {
  const _ItemRow({
    super.key,
    required this.item,
    required this.onGrams,
    required this.onRemove,
  });

  final EditableMealItem item;
  final ValueChanged<double> onGrams;
  final VoidCallback onRemove;

  @override
  State<_ItemRow> createState() => _ItemRowState();
}

class _ItemRowState extends State<_ItemRow> {
  static final RegExp _pattern = RegExp(r'^\d{0,4}$');

  late final TextEditingController _grams = TextEditingController(
    text: Formatters.decimal(widget.item.current.grams),
  );

  @override
  void dispose() {
    _grams.dispose();
    super.dispose();
  }

  void _changed(String text) {
    final g = double.tryParse(text.replaceAll(',', '.'));
    if (g != null && g > 0) widget.onGrams(g);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item.current;
    return BeeCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: AppTypography.listTitle.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  Formatters.kcal(item.kcal),
                  style: AppTypography.sectionLink.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  MealLabels.macros(item.protein, item.carbs, item.fat),
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          SizedBox(
            width: AppSizes.gramsField,
            child: Semantics(
              label: 'Gramas de ${item.name}',
              child: TextField(
                controller: _grams,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                inputFormatters: [
                  TextInputFormatter.withFunction(
                    (o, n) => _pattern.hasMatch(n.text) ? n : o,
                  ),
                ],
                onChanged: _changed,
                onTapOutside: (_) => FocusScope.of(context).unfocus(),
                style: AppTypography.fieldInput.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: const InputDecoration(
                  suffixText: 'g',
                  isDense: true,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: widget.onRemove,
            icon: const Icon(
              Icons.delete_outline_rounded,
              semanticLabel: 'Remover item',
            ),
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}
