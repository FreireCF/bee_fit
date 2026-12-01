import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/utils/validators.dart';
import '../providers/signup_controller.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_titles.dart';

/// T04: Cadastro passo 1. Só valida localmente (spec §4.10).
///
/// Voltar com algum campo preenchido pede confirmação (spec §6).
class SignupStep1Screen extends ConsumerStatefulWidget {
  const SignupStep1Screen({super.key});

  @override
  ConsumerState<SignupStep1Screen> createState() => _SignupStep1ScreenState();
}

class _SignupStep1ScreenState extends ConsumerState<SignupStep1Screen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _password;
  late final TextEditingController _confirm;
  bool _hasInput = false;

  @override
  void initState() {
    super.initState();
    final saved = ref.read(signupControllerProvider).credentials;
    _name = TextEditingController(text: saved?.name);
    _email = TextEditingController(text: saved?.email);
    _password = TextEditingController(text: saved?.password);
    _confirm = TextEditingController(text: saved?.password);
    for (final c in _controllers) {
      c.addListener(_onTextChanged);
    }
    _onTextChanged();
  }

  List<TextEditingController> get _controllers => [
    _name,
    _email,
    _password,
    _confirm,
  ];

  void _onTextChanged() {
    final hasInput = _controllers.any((c) => c.text.isNotEmpty);
    if (hasInput != _hasInput) setState(() => _hasInput = hasInput);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _confirmDiscard() async {
    final discard = await showBeeDiscardDialog(
      context,
      title: 'Descartar cadastro?',
    );
    if (discard && mounted) context.pop();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(signupControllerProvider.notifier)
        .saveCredentials(
          SignupCredentials(
            name: _name.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
          ),
        );
    context.push(AppRoutes.signupData);
  }

  @override
  Widget build(BuildContext context) {
    final emailError = ref.watch(
      signupControllerProvider.select((s) => s.emailError),
    );

    return PopScope(
      canPop: !_hasInput,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmDiscard();
      },
      child: AuthFormLayout(
        header: Column(
          children: [
            BeeHeader(
              title: 'Criar conta',
              subtitle: 'Passo 1 de 2',
              onBack: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: AppSpacing.lg),
            const BeeStepIndicator(total: 2, current: 1),
          ],
        ),
        body: Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthTitles(
                  title: 'Vamos começar',
                  subtitle:
                      'Crie sua conta para registrar seus treinos e refeições',
                ),
                const SizedBox(height: AppSpacing.xxxl),
                BeeTextField(
                  label: 'Nome completo',
                  controller: _name,
                  validator: Validators.name,
                  textCapitalization: TextCapitalization.words,
                  autofillHints: const [AutofillHints.name],
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: AppSpacing.xl),
                BeeTextField(
                  label: 'E-mail',
                  controller: _email,
                  hint: 'seuemail@exemplo.com',
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  validator: Validators.email,
                  errorText: emailError,
                  onChanged: (_) => ref
                      .read(signupControllerProvider.notifier)
                      .clearEmailError(),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: AppSpacing.xl),
                BeeTextField(
                  label: 'Senha',
                  controller: _password,
                  hint: 'Mínimo de 8 caracteres',
                  obscure: true,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: Validators.password,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: AppSpacing.xl),
                BeeTextField(
                  label: 'Confirmar senha',
                  controller: _confirm,
                  hint: 'Repita a senha',
                  obscure: true,
                  validator: (v) =>
                      Validators.confirmPassword(_password.text)(v),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
              ],
            ),
          ),
        ),
        footer: BeeButton(label: 'Continuar', onPressed: _submit),
      ),
    );
  }
}
