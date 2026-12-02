import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/tokens/tokens.dart';
import '../../../../core/services/clock.dart';
import '../../../../core/utils/formatters.dart';

/// Timer de descanso (spec §4.3): tempo desde a última série feita em
/// qualquer exercício. Antes da primeira série mostra "00:00" parado.
/// Só exibição: sem alarme nem som.
class RestTimer extends ConsumerStatefulWidget {
  const RestTimer({super.key, required this.lastSetAt});

  final DateTime? lastSetAt;

  @override
  ConsumerState<RestTimer> createState() => _RestTimerState();
}

class _RestTimerState extends ConsumerState<RestTimer> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _syncTicker();
  }

  @override
  void didUpdateWidget(RestTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lastSetAt != widget.lastSetAt) _syncTicker();
  }

  void _syncTicker() {
    _ticker?.cancel();
    _ticker = widget.lastSetAt == null
        ? null
        : Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = widget.lastSetAt;
    final elapsed = last == null
        ? Duration.zero
        : ref.read(clockProvider)().difference(last);
    final text = Formatters.stopwatch(elapsed);

    return Semantics(
      label: 'Descanso: $text',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: const BoxDecoration(
          color: AppColors.highlight,
          borderRadius: AppRadius.pillAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.timer_outlined,
              size: AppSizes.iconXs,
              color: AppColors.onHighlight,
            ),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              text,
              style: AppTypography.timer.copyWith(
                color: AppColors.onHighlight,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
