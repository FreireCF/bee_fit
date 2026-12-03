import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/design_system/widgets/widgets.dart';
import '../../../../core/errors/app_exception.dart';
import '../providers/progress_providers.dart';
import '../providers/workout_providers.dart';
import '../widgets/history_list.dart';

/// T19: todas as sessões do exercício, mais recentes primeiro
/// (spec §4.5, "Ver tudo"). Voltar leva à T18.
class ExerciseHistoryScreen extends ConsumerWidget {
  const ExerciseHistoryScreen({super.key, required this.exerciseId});

  final String? exerciseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = exerciseId;
    final name = id == null
        ? null
        : ref.watch(catalogProvider).value?.exerciseById(id)?.name;
    final progress = id == null
        ? const AsyncData(ExerciseProgress(points: []))
        : ref.watch(exerciseProgressProvider(id));

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.lg,
                AppSpacing.screenPadding,
                0,
              ),
              child: BeeHeader(title: 'Histórico', subtitle: name),
            ),
            Expanded(
              child: progress.when(
                loading: () => const BeeLoading(),
                error: (error, _) => BeeErrorState(
                  message: errorMessageOf(error),
                  onRetry: () => ref.invalidate(finishedSessionsProvider),
                ),
                data: (data) => data.isEmpty
                    ? const BeeEmptyState(
                        icon: Icons.history_rounded,
                        title: 'Finalize um treino para ver seu progresso',
                      )
                    : CustomScrollView(
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.all(
                              AppSpacing.screenPadding,
                            ),
                            sliver: SliverHistoryList(
                              points: data.points,
                              recordSessionId: data.recordSessionId,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
