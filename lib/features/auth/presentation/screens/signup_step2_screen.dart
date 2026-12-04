import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../profile/presentation/widgets/profile_form.dart';
import '../../../profile/presentation/widgets/profile_form_controller.dart';
import '../providers/auth_providers.dart';
import '../providers/signup_controller.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_titles.dart';

class SignupStep2Screen extends ConsumerStatefulWidget {
  const SignupStep2Screen({super.key});

  @override
  ConsumerState<SignupStep2Screen> createState() => _SignupStep2ScreenState();
}

class _SignupStep2ScreenState extends ConsumerState<SignupStep2Screen> {
  final _formKey = GlobalKey<FormState>();
  late final ProfileFormController _form;

  late final bool _profileOnly;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authStateProvider).value;
    _profileOnly = user != null;
    _form = ProfileFormController();
    if (_profileOnly) _form.name.text = user?.displayName ?? '';
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final result = await ref
        .read(signupControllerProvider.notifier)
        .submit(_form.toData());
    if (!mounted) return;
    switch (result) {
      case SignupResult.emailInUse:
        context.pop();
      case SignupResult.missingCredentials:
        context.go(AppRoutes.signup);
      case SignupResult.success || SignupResult.failure:
        break;
    }
  }

  void _back() {
    if (_profileOnly) {
      ref.read(signOutControllerProvider.notifier).signOut();
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(signupControllerProvider.select((s) => s.submission), (_, next) {
      if (next.hasError && !next.isLoading) {
        showBeeSnackBar(
          context,
          errorMessageOf(next.error),
          type: BeeSnackBarType.error,
        );
      }
    });
    final loading = ref.watch(
      signupControllerProvider.select((s) => s.submission.isLoading),
    );

    return PopScope(
      canPop: !_profileOnly,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: AuthFormLayout(
        header: Column(
          children: [
            BeeHeader(
              title: 'Seus dados',
              subtitle: _profileOnly ? null : 'Passo 2 de 2',
              onBack: _back,
            ),
            if (!_profileOnly) ...[
              const SizedBox(height: AppSpacing.lg),
              const BeeStepIndicator(total: 2, current: 2),
            ],
          ],
        ),
        body: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthTitles(
                title: 'Conte um pouco sobre você',
                subtitle:
                    'Usamos esses dados para calcular sua meta diária de '
                    'calorias',
              ),
              const SizedBox(height: AppSpacing.xxxl),
              ProfileForm(controller: _form, showName: _profileOnly),
            ],
          ),
        ),
        footer: BeeButton(
          label: _profileOnly ? 'Concluir cadastro' : 'Criar conta',
          loading: loading,
          onPressed: _submit,
        ),
      ),
    );
  }
}
