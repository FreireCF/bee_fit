import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/widgets/bee_snack_bar.dart';
import 'providers/active_session_controller.dart';
import 'providers/workout_providers.dart';
import 'widgets/add_exercise_sheet.dart';

/// "+ Exercício" (T13 e T14): abre a T15 e adiciona o escolhido.
Future<void> addExerciseToSession(BuildContext context, WidgetRef ref) async {
  final catalog = ref.read(catalogProvider).value;
  final controller = ref.read(activeSessionControllerProvider.notifier);
  final session = controller.current;
  if (catalog == null || session == null) return;

  final available = ref
      .read(activeSessionEditorProvider)
      .availableToAdd(catalog, session);
  final chosen = await showAddExerciseSheet(
    context,
    catalog: catalog,
    available: available,
  );
  if (chosen == null) return;
  controller.addExercise(catalog, chosen);
  if (context.mounted) {
    showBeeSnackBar(
      context,
      '${chosen.name} adicionado',
      type: BeeSnackBarType.success,
    );
  }
}
