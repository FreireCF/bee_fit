import 'package:bee_fit/core/errors/app_exception.dart';
import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/auth_providers.dart';
import 'package:bee_fit/features/profile/data/firestore_profile_repository.dart';
import 'package:bee_fit/features/profile/presentation/providers/profile_providers.dart';
import 'package:bee_fit/features/workout/data/asset_catalog_repository.dart';
import 'package:bee_fit/features/workout/data/firestore_cardio_repository.dart';
import 'package:bee_fit/features/workout/presentation/providers/cardio_form_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_cardio_repository.dart';
import '../../../../fakes/fake_profile_repository.dart';
import '../../../../fakes/test_catalog.dart';

void main() {
  late FakeCardioRepository cardio;
  late ProviderContainer container;
  final now = DateTime(2026, 9, 28, 10);

  setUp(() async {
    cardio = FakeCardioRepository();
    container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
        ),
        profileRepositoryProvider.overrideWithValue(
          FakeProfileRepository({
            FakeAuthRepository.defaultUser.uid: sampleProfile(),
          }),
        ),
        catalogRepositoryProvider.overrideWithValue(FakeCatalogRepository()),
        cardioRepositoryProvider.overrideWithValue(cardio),
        clockProvider.overrideWithValue(() => now),
      ],
      retry: (_, _) => null,
    );
    container.listen(cardioFormControllerProvider, (_, _) {});
    container.listen(authStateProvider, (_, _) {});
    container.listen(userProfileProvider, (_, _) {});
    await container.read(authStateProvider.future);
    await container.read(userProfileProvider.future);
  });

  CardioFormController controller() =>
      container.read(cardioFormControllerProvider.notifier);

  test('salva com as kcal pelo MET e o peso do perfil (69 kg)', () async {
    final saved = await controller().save(
      modalityId: 'corrida',
      durationMin: 30,
      distanceKm: 5.5,
      dateTime: DateTime(2026, 9, 28, 7),
    );

    expect(saved, isNotNull);
    expect(cardio.entries.single.estimatedKcal, 338);
    expect(cardio.entries.single.distanceKm, 5.5);
    expect(container.read(cardioFormControllerProvider).hasError, isFalse);
  });

  test('data no futuro é recusada', () async {
    final saved = await controller().save(
      modalityId: 'corrida',
      durationMin: 30,
      dateTime: now.add(const Duration(minutes: 1)),
    );

    expect(saved, isNull);
    expect(cardio.entries, isEmpty);
    final state = container.read(cardioFormControllerProvider);
    expect(state.error, isA<ValidationException>());
    expect(
      (state.error! as AppException).message,
      CardioFormController.futureDateMessage,
    );
  });

  test('duração fora de 1–600, distância ≤ 0 e modalidade inválida', () async {
    for (final (modality, minutes, km) in [
      ('corrida', 0, null),
      ('corrida', 601, null),
      ('corrida', 30, 0.0),
      ('natacao_inexistente', 30, null),
    ]) {
      final saved = await controller().save(
        modalityId: modality,
        durationMin: minutes,
        distanceKm: km,
        dateTime: now,
      );
      expect(saved, isNull, reason: '$modality $minutes $km');
      expect(
        container.read(cardioFormControllerProvider).error,
        isA<ValidationException>(),
      );
    }
    expect(cardio.entries, isEmpty);
  });
}
