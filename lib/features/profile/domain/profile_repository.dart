import 'user_profile.dart';

abstract interface class ProfileRepository {
  Stream<UserProfile?> watchProfile(String uid);

  Future<void> saveProfile(String uid, UserProfile profile);
}
