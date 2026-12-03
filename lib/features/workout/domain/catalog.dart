import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog.freezed.dart';

/// Grupo muscular do catálogo (spec §4.3, §10.3).
@freezed
abstract class MuscleGroup with _$MuscleGroup {
  const factory MuscleGroup({
    required String id,
    required String name,

    /// Caminho do SVG; `null` usa um ícone provisório.
    String? iconAsset,
    required int order,
  }) = _MuscleGroup;
}

/// Exercício do catálogo com a prescrição padrão.
@freezed
abstract class Exercise with _$Exercise {
  const Exercise._();

  const factory Exercise({
    required String id,
    required String name,
    required String groupId,
    required List<String> muscles,

    /// Séries iniciais da tabela (o usuário pode mudar).
    required int sets,

    /// Repetições-alvo; `null` quando [toFailure].
    int? reps,
    required bool toFailure,
    required List<String> instructions,

    /// Imagem futura; no MVP é sempre `null` (placeholder).
    String? image,
  }) = _Exercise;
}

/// Modalidade de cardio com o MET para estimar calorias (Fase 3).
@freezed
abstract class CardioModality with _$CardioModality {
  const factory CardioModality({
    required String id,
    required String name,
    required double met,
  }) = _CardioModality;
}

/// Catálogo empacotado: grupos, exercícios e cardio.
@freezed
abstract class Catalog with _$Catalog {
  const Catalog._();

  const factory Catalog({
    required List<MuscleGroup> groups,
    required List<Exercise> exercises,
    required List<CardioModality> cardio,
  }) = _Catalog;

  /// Grupos na ordem de exibição.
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

  /// Exercícios do grupo, na ordem do catálogo.
  List<Exercise> exercisesOf(String groupId) =>
      exercises.where((e) => e.groupId == groupId).toList();
}
