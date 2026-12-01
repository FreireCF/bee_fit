import 'user_profile.dart';

/// Acesso ao perfil em `users/{uid}`. Erros chegam como `AppException`.
abstract interface class ProfileRepository {
  /// Emite o perfil (ou `null` se o documento ainda não existe) a cada mudança.
  Stream<UserProfile?> watchProfile(String uid);

  /// Grava o perfil completo do usuário.
  Future<void> saveProfile(String uid, UserProfile profile);
}
