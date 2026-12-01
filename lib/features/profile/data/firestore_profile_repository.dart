import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../domain/profile_repository.dart';
import '../domain/user_profile.dart';
import 'dtos/user_profile_dto.dart';

part 'firestore_profile_repository.g.dart';

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) =>
    FirestoreProfileRepository(FirebaseFirestore.instance);

/// Perfil em `users/{uid}` no Cloud Firestore (spec §10.1).
class FirestoreProfileRepository implements ProfileRepository {
  FirestoreProfileRepository(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection('users').doc(uid);

  @override
  Stream<UserProfile?> watchProfile(String uid) {
    return _doc(uid)
        .snapshots()
        .map((snapshot) {
          final data = snapshot.data();
          if (data == null) return null;
          return UserProfileDto.fromJson(data).toEntity();
        })
        .handleError(
          (Object e, StackTrace st) =>
              throw FirebaseErrorMapper.fromError(e, st),
        );
  }

  @override
  Future<void> saveProfile(String uid, UserProfile profile) async {
    try {
      await _doc(uid).set(UserProfileDto.fromEntity(profile).toJson());
    } catch (e, st) {
      throw FirebaseErrorMapper.fromError(e, st);
    }
  }
}
