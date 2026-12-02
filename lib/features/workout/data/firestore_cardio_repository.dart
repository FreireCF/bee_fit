import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/cardio_entry.dart';
import '../domain/workout_repositories.dart';
import 'dtos/cardio_dto.dart';

part 'firestore_cardio_repository.g.dart';

@Riverpod(keepAlive: true)
CardioRepository cardioRepository(Ref ref) =>
    FirestoreCardioRepository(FirebaseFirestore.instance);

/// Cardio em `users/{uid}/cardio` (spec §10.1).
///
/// Como no treino, a gravação não espera a confirmação do servidor: offline
/// a tela travaria até a conexão voltar. Falhas de gravação são logadas.
class FirestoreCardioRepository implements CardioRepository {
  FirestoreCardioRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _cardio(String uid) =>
      _firestore.collection('users').doc(uid).collection('cardio');

  @override
  Future<CardioEntry> addCardio(String uid, CardioEntry entry) async {
    final doc = _cardio(uid).doc();
    doc.set(CardioDto.fromEntity(entry).toJson()).catchError((
      Object e,
      StackTrace st,
    ) {
      debugPrint('Falha ao gravar o cardio: $e\n$st');
    });
    return entry.copyWith(id: doc.id);
  }
}
