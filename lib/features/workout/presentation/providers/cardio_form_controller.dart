import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../data/firestore_cardio_repository.dart';
import '../../domain/cardio_calorie_calculator.dart';
import '../../domain/cardio_entry.dart';
import 'workout_providers.dart';

part 'cardio_form_controller.g.dart';

@Riverpod(keepAlive: true)
CardioCalorieCalculator cardioCalorieCalculator(Ref ref) =>
    const CardioCalorieCalculator();

/// Salva o cardio da T17 (spec §4.4). O estado indica o andamento.
@riverpod
class CardioFormController extends _$CardioFormController {
  static const String futureDateMessage =
      'A data e a hora não podem estar no futuro.';

  @override
  FutureOr<void> build() {}

  /// Grava o registro e devolve-o (ou `null` com o erro no estado).
  Future<CardioEntry?> save({
    required String modalityId,
    required int durationMin,
    double? distanceKm,
    required DateTime dateTime,
  }) async {
    state = const AsyncLoading();
    CardioEntry? saved;
    state = await AsyncValue.guard(() async {
      final uid = ref.read(authStateProvider).value?.uid;
      if (uid == null) throw const PermissionException();
      if (!CardioCalorieCalculator.isValidDuration(durationMin)) {
        throw const ValidationException('Duração entre 1 e 600 minutos.');
      }
      if (distanceKm != null && distanceKm <= 0) {
        throw const ValidationException('Distância inválida.');
      }
      if (dateTime.isAfter(ref.read(clockProvider)())) {
        throw const ValidationException(futureDateMessage);
      }
      final catalog = await ref.read(catalogProvider.future);
      final modality = catalog.cardio.where((m) => m.id == modalityId);
      if (modality.isEmpty) {
        throw const ValidationException('Selecione a modalidade.');
      }
      final profile = await ref.read(userProfileProvider.future);
      if (profile == null) throw const NotFoundException();
      final entry = CardioEntry(
        modalityId: modalityId,
        dateTime: dateTime,
        durationMin: durationMin,
        distanceKm: distanceKm,
        estimatedKcal: ref
            .read(cardioCalorieCalculatorProvider)
            .estimate(
              met: modality.first.met,
              weightKg: profile.weightKg,
              durationMin: durationMin,
            ),
      );
      saved = await ref.read(cardioRepositoryProvider).addCardio(uid, entry);
    });
    return saved;
  }
}
