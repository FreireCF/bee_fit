import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/profile/presentation/providers/reminder_providers.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

/// Raiz do app: tema, localização pt-BR e router (spec §11.4, §11.7).
class BeeFitApp extends ConsumerWidget {
  const BeeFitApp({super.key});

  static const Locale locale = Locale('pt', 'BR');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Agenda o lembrete diário na abertura e o mantém em dia (spec §4.9).
    ref.listen(reminderSyncProvider, (_, _) {});
    return MaterialApp.router(
      title: 'BeeFit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      locale: locale,
      supportedLocales: const [locale],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
