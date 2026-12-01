import 'package:flutter/material.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/bee_loading.dart';
import '../../../../core/design_system/widgets/bee_logo.dart';

/// T01: aparece enquanto a sessão é verificada. O redirect central decide o
/// destino (spec §5.2).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BeeLogo(),
              SizedBox(height: AppSpacing.xxxl),
              BeeLoading(),
            ],
          ),
        ),
      ),
    );
  }
}
