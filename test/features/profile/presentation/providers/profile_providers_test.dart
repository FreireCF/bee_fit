import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/auth/presentation/providers/auth_providers.dart';
import 'package:bee_fit/features/profile/data/firestore_profile_repository.dart';
import 'package:bee_fit/features/profile/presentation/providers/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fakes/fake_auth_repository.dart';
import '../../../../fakes/fake_profile_repository.dart';

void main() {
  test('userProfile segue o usuário logado e zera ao sair', () async {
    final auth = FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser);
    final profiles = FakeProfileRepository({
      FakeAuthRepository.defaultUser.uid: sampleProfile(),
    });
    final container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(profiles),
      ],
    );

    container.listen(userProfileProvider, (_, _) {});
    await container.read(authStateProvider.future);
    expect(await container.read(userProfileProvider.future), sampleProfile());

    await auth.signOut();
    await container.read(authStateProvider.future);
    await pumpEventQueue();
    expect(container.read(userProfileProvider).value, isNull);
  });
}
