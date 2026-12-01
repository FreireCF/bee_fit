import 'package:flutter/material.dart';

import '../tokens/tokens.dart';

/// Mensagem padrão dos diálogos de descarte (spec §6).
const String kBeeDiscardMessage = 'As informações preenchidas serão perdidas.';

/// Mostra um diálogo de confirmação (spec §12.1).
///
/// Retorna `true` só quando o usuário confirma. Fechar pelo voltar do
/// Android ou tocando fora conta como cancelar.
Future<bool> showBeeConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Cancelar',
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => BeeConfirmDialog(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      destructive: destructive,
    ),
  );
  return result ?? false;
}

/// Diálogo padrão de descarte: "Continuar editando" e "Descartar" (spec §6).
Future<bool> showBeeDiscardDialog(
  BuildContext context, {
  required String title,
}) {
  return showBeeConfirmDialog(
    context,
    title: title,
    message: kBeeDiscardMessage,
    confirmLabel: 'Descartar',
    cancelLabel: 'Continuar editando',
    destructive: true,
  );
}

/// Conteúdo do diálogo de [showBeeConfirmDialog].
class BeeConfirmDialog extends StatelessWidget {
  const BeeConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    this.destructive = false,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: destructive ? AppColors.error : AppColors.primary,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
