import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/tokens.dart';

/// Campo de texto com rótulo acima (spec §12.1).
///
/// Com [obscure], mostra o botão de olho para exibir ou ocultar o texto.
class BeeTextField extends StatefulWidget {
  const BeeTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.suffixText,
    this.keyboardType,
    this.obscure = false,
    this.validator,
    this.errorText,
    this.textInputAction,
    this.onSubmitted,
    this.onChanged,
    this.inputFormatters,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;

  /// Unidade à direita do valor (ex.: "kg", "cm", "anos").
  final String? suffixText;
  final TextInputType? keyboardType;
  final bool obscure;
  final FormFieldValidator<String>? validator;

  /// Erro vindo de fora do formulário (ex.: "e-mail já em uso").
  final String? errorText;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final bool enabled;

  @override
  State<BeeTextField> createState() => _BeeTextFieldState();
}

class _BeeTextFieldState extends State<BeeTextField> {
  late bool _hidden = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: AppTypography.fieldLabel.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          keyboardType: widget.keyboardType,
          obscureText: _hidden,
          enableSuggestions: !widget.obscure,
          autocorrect: !widget.obscure,
          validator: widget.validator,
          forceErrorText: widget.errorText,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onSubmitted,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormatters,
          autofillHints: widget.autofillHints,
          textCapitalization: widget.textCapitalization,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          scrollPadding: const EdgeInsets.only(
            bottom: AppSizes.buttonHeight * 2,
          ),
          style: AppTypography.fieldInput.copyWith(
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            suffixText: widget.suffixText,
            errorMaxLines: 2,
            suffixIcon: widget.obscure
                ? IconButton(
                    onPressed: () => setState(() => _hidden = !_hidden),
                    icon: Icon(
                      _hidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: AppSizes.iconSm,
                      color: AppColors.textSecondary,
                      semanticLabel: _hidden
                          ? 'Mostrar senha'
                          : 'Ocultar senha',
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
