import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';

/// Esqueleto das telas de autenticação (spec §11.6): conteúdo rolável e
/// rodapé fixo, que sobe junto com o teclado.
class AuthFormLayout extends StatelessWidget {
  const AuthFormLayout({
    super.key,
    required this.body,
    required this.footer,
    this.header,
  });

  /// Fica fixo no topo (ex.: `BeeHeader` + `BeeStepIndicator`).
  final Widget? header;
  final Widget body;

  /// Botão principal e ações secundárias.
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (header != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    AppSpacing.lg,
                    AppSpacing.screenPadding,
                    0,
                  ),
                  child: header,
                ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.screenPadding),
                  child: body,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.sm,
                  AppSpacing.screenPadding,
                  AppSpacing.xl,
                ),
                child: footer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
