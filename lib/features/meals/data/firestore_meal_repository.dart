import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/firebase_error_mapper.dart';
import '../domain/meal.dart';
import '../domain/meal_repositories.dart';
import 'dtos/meal_dto.dart';

part 'firestore_meal_repository.g.dart';

@Riverpod(keepAlive: true)
MealRepository mealRepository(Ref ref) =>
    FirestoreMealRepository(FirebaseFirestore.instance);

/// Refeições em `users/{uid}/refeicoes` (spec §10.1).
///
/// Como no treino, as gravações não esperam a confirmação do servidor:
/// offline a tela travaria até a conexão voltar. Falhas são logadas.
class FirestoreMealRepository implements MealRepository {
  FirestoreMealRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _meals(String uid) =>
      _firestore.collection('users').doc(uid).collection('refeicoes');

  @override
  Stream<List<Meal>> watchMealsBetween(
    String uid,
    DateTime start,
    DateTime end,
  ) {
    // Intervalo e ordenação no mesmo campo: sem índice composto.
    return _meals(uid)
        .where('dataHora', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('dataHora', isLessThan: Timestamp.fromDate(end))
        .orderBy('dataHora')
        .snapshots()
        .map(
          (snapshot) => [
            for (final doc in snapshot.docs)
              MealDto.fromJson(doc.data()).toEntity(doc.id),
          ],
        )
        .handleError(
          (Object e, StackTrace st) =>
              throw FirebaseErrorMapper.fromError(e, st),
        );
  }

  @override
  Stream<Meal?> watchMeal(String uid, String id) {
    return _meals(uid)
        .doc(id)
        .snapshots()
        .map((doc) {
          final data = doc.data();
          return data == null ? null : MealDto.fromJson(data).toEntity(doc.id);
        })
        .handleError(
          (Object e, StackTrace st) =>
              throw FirebaseErrorMapper.fromError(e, st),
        );
  }

  @override
  Future<Meal> addMeal(String uid, Meal meal) async {
    final doc = _meals(uid).doc();
    _commit(doc.set(MealDto.fromEntity(meal).toJson()));
    return meal.copyWith(id: doc.id);
  }

  @override
  Future<void> updateMeal(String uid, Meal meal) async {
    _commit(_meals(uid).doc(meal.id).set(MealDto.fromEntity(meal).toJson()));
  }

  @override
  Future<void> deleteMeal(String uid, String id) async {
    _commit(_meals(uid).doc(id).delete());
  }

  void _commit(Future<void> write) {
    write.catchError((Object e, StackTrace st) {
      debugPrint('Falha ao gravar a refeição: $e\n$st');
    });
  }
}
