import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog.freezed.dart';

@freezed
abstract class MuscleGroup with _$MuscleGroup {
  const factory MuscleGroup({
    required String id,
    required String name,

    String? iconAsset,
    required int order,
  }) = _MuscleGroup;
}

@freezed
abstract class Exercise with _$Exercise {
  const Exercise._();

  const factory Exercise({
    required String id,
    required String name,
    required String groupId,
    required List<String> muscles,

    required int sets,

    int? reps,
    required bool toFailure,
    required List<String> instructions,

    String? image,
  }) = _Exercise;
}

@freezed
abstract class CardioModality with _$CardioModality {
  const factory CardioModality({
    required String id,
    required String name,
    required double met,
  }) = _CardioModality;
}

@freezed
abstract class Catalog with _$Catalog {
  const Catalog._();

  const factory Catalog({
    required List<MuscleGroup> groups,
    required List<Exercise> exercises,
    required List<CardioModality> cardio,
  }) = _Catalog;

  List<MuscleGroup> get sortedGroups =>
      [...groups]..sort((a, b) => a.order.compareTo(b.order));

  MuscleGroup? groupById(String id) {
    for (final g in groups) {
      if (g.id == id) return g;
    }
    return null;
  }

  Exercise? exerciseById(String id) {
    for (final e in exercises) {
      if (e.id == id) return e;
    }
    return null;
  }

  CardioModality? cardioById(String id) {
    for (final c in cardio) {
      if (c.id == id) return c;
    }
    return null;
  }

  List<Exercise> exercisesOf(String groupId) =>
      exercises.where((e) => e.groupId == groupId).toList();
}
