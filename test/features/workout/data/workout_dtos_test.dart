import 'package:bee_fit/features/workout/data/asset_catalog_repository.dart';
import 'package:bee_fit/features/workout/data/dtos/session_dtos.dart';
import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/workout_session.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('catálogo real (assets/catalog/catalog.json)', () {
    test('9 grupos × 6 exercícios, ids únicos e grupos válidos', () async {
      final catalog = await AssetCatalogRepository(rootBundle).load();

      expect(catalog.sortedGroups.map((g) => g.id), [
        'peito',
        'costas',
        'quadriceps',
        'posterior',
        'gluteos',
        'ombros',
        'biceps',
        'triceps',
        'abdomen',
      ]);
      expect(catalog.exercises, hasLength(54));
      expect(catalog.exercises.map((e) => e.id).toSet(), hasLength(54));
      for (final g in catalog.groups) {
        expect(catalog.exercisesOf(g.id), hasLength(6), reason: g.id);
      }
      expect(catalog.cardio, hasLength(9));
    });

    test('todos com 3 séries, reps-alvo ou até a falha (P12)', () async {
      final catalog = await AssetCatalogRepository(rootBundle).load();
      for (final e in catalog.exercises) {
        expect(e.sets, 3, reason: e.id);
        expect(
          e.toFailure ? e.reps == null : (e.reps ?? 0) > 0,
          isTrue,
          reason: e.id,
        );
        expect(e.instructions, isNotEmpty, reason: e.id);
        expect(e.muscles, isNotEmpty, reason: e.id);
      }
      expect(catalog.exerciseById('supino_reto')!.reps, 8);
      expect(catalog.exerciseById('flexao')!.toFailure, isTrue);
    });

    test('ícones: SVG do grupo; abdômen sem ícone', () async {
      final catalog = await AssetCatalogRepository(rootBundle).load();
      expect(catalog.groupById('biceps')!.iconAsset, 'assets/icons/biceps.svg');
      expect(catalog.groupById('abdomen')!.iconAsset, isNull);
    });
  });

  group('sessão finalizada (sessoes/{id})', () {
    final session = WorkoutSession(
      startedAt: DateTime(2026, 12, 1, 18),
      endedAt: DateTime(2026, 12, 1, 19, 5),
      groupIds: const ['peito'],
      exercises: const [
        SessionExercise(
          exerciseId: 'supino',
          sets: [SetEntry(reps: 8, weightKg: 62.5)],
        ),
      ],
      totalVolume: 500,
      records: const ['supino'],
    );

    test('campos da spec §10.1', () {
      final json = WorkoutSessionDto.fromEntity(session).toJson();
      expect(json['inicio'], Timestamp.fromDate(DateTime(2026, 12, 1, 18)));
      expect(json['fim'], isA<Timestamp>());
      expect(json['grupos'], ['peito']);
      expect(json['exercicioIds'], ['supino']);
      expect(json['volumeTotal'], 500);
      expect(json['recordes'], ['supino']);
      expect(json['exercicios'], [
        {
          'exercicioId': 'supino',
          'series': [
            {'reps': 8, 'cargaKg': 62.5},
          ],
        },
      ]);
    });

    test('ida e volta', () {
      final json = WorkoutSessionDto.fromEntity(session).toJson();
      expect(
        WorkoutSessionDto.fromJson(json).toEntity('abc'),
        session.copyWith(id: 'abc'),
      );
    });

    test('carga inteira no Firestore vira double', () {
      final json = WorkoutSessionDto.fromEntity(session).toJson();
      (json['exercicios'] as List).first['series'] = [
        {'reps': 8, 'cargaKg': 60},
      ];
      expect(
        WorkoutSessionDto.fromJson(json)
            .toEntity('x')
            .exercises
            .first
            .sets
            .first
            .weightKg,
        60.0,
      );
    });
  });

  group('sessão em andamento (estado/sessaoAtiva)', () {
    final active = ActiveSession(
      startedAt: DateTime(2026, 12, 1, 18),
      groupIds: const ['peito'],
      exercises: const [
        ActiveExercise(
          exerciseId: 'supino',
          sets: [
            ActiveSet(reps: 8, weightKg: 60, done: true),
            ActiveSet(reps: 8),
            ActiveSet(),
          ],
        ),
      ],
      lastSetAt: DateTime(2026, 12, 1, 18, 10),
    );

    test('guarda séries não feitas e valores digitados', () {
      final json = ActiveSessionDto.fromEntity(active).toJson();
      expect(json['ultimaSerieEm'], isA<Timestamp>());
      expect((json['exercicios'] as List).first['series'], [
        {'reps': 8, 'cargaKg': 60.0, 'feita': true},
        {'reps': 8, 'cargaKg': null, 'feita': false},
        {'reps': null, 'cargaKg': null, 'feita': false},
      ]);
      expect(json.containsKey('fim'), isFalse);
      expect(json.containsKey('volumeTotal'), isFalse);
    });

    test('ida e volta, com e sem ultimaSerieEm', () {
      final json = ActiveSessionDto.fromEntity(active).toJson();
      expect(ActiveSessionDto.fromJson(json).toEntity(), active);

      final noTimer = active.copyWith(lastSetAt: null);
      expect(
        ActiveSessionDto.fromJson(ActiveSessionDto.fromEntity(noTimer).toJson())
            .toEntity(),
        noTimer,
      );
    });
  });
}
