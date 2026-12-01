import 'package:flutter/material.dart';

import '../../core/design_system/tokens/tokens.dart';
import '../../core/design_system/widgets/widgets.dart';

/// Ação de navegação exibida numa [PlaceholderScreen].
class PlaceholderAction {
  const PlaceholderAction(this.label, this.onPressed);

  final String label;
  final void Function(BuildContext context) onPressed;
}

/// Tela provisória da Fase 0. Cada rota usa uma até a tela real existir.
///
/// TODO(bee-fit): remover quando todas as telas da spec §3 estiverem prontas.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    this.isTabRoot = false,
    this.showBack = true,
    this.details,
    this.actions = const [],
  });

  final String title;

  /// Raiz de aba: usa `BeeScreenTitle` em vez de `BeeHeader`.
  final bool isTabRoot;

  /// Mostra a seta de voltar no `BeeHeader`.
  final bool showBack;

  /// Texto extra (ex.: parâmetros recebidos pela rota).
  final String? details;
  final List<PlaceholderAction> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            if (isTabRoot)
              BeeScreenTitle(title: title)
            else
              BeeHeader(title: title, showBack: showBack),
            const SizedBox(height: AppSpacing.xxxl),
            Text(
              'Em construção',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            if (details != null) ...[
              const SizedBox(height: AppSpacing.xxs),
              Text(
                details!,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            for (final action in actions) ...[
              const SizedBox(height: AppSpacing.lg),
              BeeButton(
                label: action.label,
                variant: BeeButtonVariant.secondary,
                onPressed: () => action.onPressed(context),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
