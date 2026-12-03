import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/notification_service.dart';

import '../../data/firebase_auth_repository.dart';
import '../../domain/auth_user.dart';

part 'auth_providers.g.dart';

/// Usuário logado (ou `null`). Fonte do redirect central (spec §5.2) e de
/// todos os providers que dependem do usuário (spec §9).
@Riverpod(keepAlive: true)
Stream<AuthUser?> authState(Ref ref) =>
    ref.watch(authRepositoryProvider).authStateChanges();

/// Encerra a sessão. O redirect leva ao Login (spec §4.10).
@riverpod
class SignOutController extends _$SignOutController {
  @override
  FutureOr<void> build() {}

  Future<void> signOut() async {
    state = const AsyncLoading();
    // Cancela os lembretes antes (spec §4.9). Uma falha aqui não impede
    // a saída: sem perfil, o `reminderSyncProvider` cancela de novo.
    try {
      await ref.read(notificationServiceProvider).cancelAll();
    } catch (e) {
      debugPrint('Falha ao cancelar os lembretes: $e');
    }
    final result = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).signOut(),
    );
    if (ref.mounted) state = result;
  }
}
