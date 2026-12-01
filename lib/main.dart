import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Intl.defaultLocale = 'pt_BR';
  await initializeDateFormatting('pt_BR');

  // TODO(bee-fit): Firebase.initializeApp entra na Fase 1, depois do
  // `flutterfire configure` (spec §18).

  runApp(const ProviderScope(child: BeeFitApp()));
}
