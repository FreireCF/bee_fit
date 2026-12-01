import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/validators.dart';
import '../providers/forgot_password_controller.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_titles.dart';

/// Mensagem neutra, igual para qualquer e-mail (spec §4.10).
const String kPasswordResetSentMessage =
    'Se o e-mail estiver cadastrado, você receberá um link para redefinir a '
    'senha.';

/// T03: envio do link de redefinição de senha. Volta para o Login.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    ref.read(forgotPasswordControllerProvider.notifier).send(_email.text);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(forgotPasswordControllerProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final state = ref.watch(forgotPasswordControllerProvider);
    final sent = state.value ?? false;

    return AuthFormLayout(
      header: const BeeHeader(title: 'Esqueci a senha'),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthTitles(
              title: 'Redefinir senha',
              subtitle:
                  'Informe o e-mail da sua conta para receber o link de '
                  'redefinição.',
            ),
            const SizedBox(height: AppSpacing.xxxl),
            BeeTextField(
              label: 'E-mail',
              controller: _email,
              hint: 'seuemail@exemplo.com',
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              validator: Validators.email,
              enabled: !sent,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _submit(),
            ),
            if (sent) ...[
              const SizedBox(height: AppSpacing.xl),
              const _SentMessage(),
            ],
          ],
        ),
      ),
      footer: sent
          ? BeeButton(
              label: 'Voltar ao login',
              variant: BeeButtonVariant.secondary,
              onPressed: () => context.pop(),
            )
          : BeeButton(
              label: 'Enviar link',
              loading: state.isLoading,
              onPressed: _submit,
            ),
    );
  }
}

class _SentMessage extends StatelessWidget {
  const _SentMessage();

  @override
  Widget build(BuildContext context) {
    return BeeCard(
      color: AppColors.primarySoft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.mark_email_read_outlined,
            size: AppSizes.iconMd,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Text(
              kPasswordResetSentMessage,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
