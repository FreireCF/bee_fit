import 'package:bee_fit/features/workout/domain/active_session.dart';
import 'package:bee_fit/features/workout/domain/active_session_editor.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/test_catalog.dart';

void main() {
  const editor = ActiveSessionEditor();
  final now = DateTime(2026, 12, 1, 18);

  ActiveSession create(Set<String> groups) =>
      editor.create(catalog: testCatalog, groupIds: groups, now: now);

  group('montagem', () {
    test('Peito + Costas: exercícios na ordem do catálogo, por grupo', () {
      // Costas foi escolhido primeiro, mas Peito vem antes no catálogo.
      final session = create({'costas', 'peito'});

      expect(session.groupIds, ['peito', 'costas']);
      expect(session.exercises.map((e) => e.exerciseId), [
        'supino',
        'crucifixo',
        'flexao',
        'puxada',
        'remada',
      ]);
      expect(session.startedAt, now);
      expect(session.lastSetAt, isNull);
    });

    test('cada exercício começa com as séries do catálogo, vazias', () {
      final session = create({'peito'});
      final sets = session.exercises.first.sets;
      expect(sets, hasLength(3));
      expect(sets.every((s) => !s.done && s.reps == null), isTrue);
    });

    test('título com " + "', () {
      expect(editor.title(testCatalog, ['peito', 'costas']), 'Peito + Costas');
      expect(editor.title(testCatalog, ['abdomen']), 'Abdômen');
    });

    test('sem grupos é inválido', () {
      expect(() => create({}), throwsArgumentError);
    });
  });

  group('adicionar exercício (T15)', () {
    test('lista só os exercícios dos grupos da sessão que faltam', () {
      var session = create({'peito'});
      expect(editor.availableToAdd(testCatalog, session), isEmpty);

      session = session.copyWith(
        exercises: session.exercises
            .where((e) => e.exerciseId != 'crucifixo')
            .toList(),
      );
      expect(editor.availableToAdd(testCatalog, session).map((e) => e.id), [
        'crucifixo',
      ]);
    });

    test('entra no fim da seção do grupo dele', () {
      var session = create({'peito', 'costas'});
      session = session.copyWith(
        exercises: session.exercises
            .where((e) => e.exerciseId != 'crucifixo')
            .toList(),
      );
      final crucifixo = testCatalog.exerciseById('crucifixo')!;

      session = editor.addExercise(testCatalog, session, crucifixo);

      expect(session.exercises.map((e) => e.exerciseId), [
        'supino',
        'flexao',
        'crucifixo',
        'puxada',
        'remada',
      ]);
    });

    test('seção vazia: entra depois dos grupos anteriores', () {
      var session = create({'peito', 'costas'});
      session = session.copyWith(
        exercises: session.exercises
            .where((e) => !['puxada', 'remada'].contains(e.exerciseId))
            .toList(),
      );
      session = editor.addExercise(
        testCatalog,
        session,
        testCatalog.exerciseById('remada')!,
      );
      expect(session.exercises.last.exerciseId, 'remada');
    });

    test('ignora exercício de grupo fora da sessão', () {
      final session = create({'peito'});
      expect(
        editor.addExercise(
          testCatalog,
          session,
          testCatalog.exerciseById('puxada')!,
        ),
        session,
      );
    });

    test('não duplica', () {
      final session = create({'peito'});
      expect(
        editor.addExercise(
          testCatalog,
          session,
          testCatalog.exerciseById('supino')!,
        ),
        session,
      );
    });
  });

  group('séries', () {
    test('marcar exige reps e carga; carga 0 vale', () {
      var session = create({'peito'});
      expect(
        () => editor.toggleSet(session, 'supino', 0, now),
        throwsStateError,
      );

      session = editor.updateSet(session, 'supino', 0, reps: 10, weightKg: 0);
      session = editor.toggleSet(session, 'supino', 0, now);
      expect(session.exercise('supino')!.sets.first.done, isTrue);
    });

    test('marcar reinicia o timer; desmarcar não mexe nele', () {
      var session = create({'peito'});
      session = editor.updateSet(session, 'supino', 0, reps: 8, weightKg: 60);
      session = editor.updateSet(session, 'supino', 1, reps: 8, weightKg: 60);

      session = editor.toggleSet(session, 'supino', 0, now);
      expect(session.lastSetAt, now);

      final later = now.add(const Duration(minutes: 2));
      session = editor.toggleSet(session, 'supino', 1, later);
      expect(session.lastSetAt, later);

      session = editor.toggleSet(
        session,
        'supino',
        1,
        later.add(const Duration(minutes: 1)),
      );
      expect(session.exercise('supino')!.sets[1].done, isFalse);
      expect(session.lastSetAt, later);
    });

    test('apagar valores', () {
      var session = create({'peito'});
      session = editor.updateSet(session, 'supino', 0, reps: 8, weightKg: 60);
      session = editor.updateSet(session, 'supino', 0, clearReps: true);
      final set = session.exercise('supino')!.sets.first;
      expect(set.reps, isNull);
      expect(set.weightKg, 60);
    });

    test('adicionar e remover séries não feitas, mínimo de 1', () {
      var session = create({'peito'});
      session = editor.addSet(session, 'supino');
      expect(session.exercise('supino')!.sets, hasLength(4));

      session = editor.removeSet(session, 'supino', 3);
      session = editor.removeSet(session, 'supino', 2);
      session = editor.removeSet(session, 'supino', 1);
      expect(session.exercise('supino')!.sets, hasLength(1));

      expect(editor.canRemoveSet(session, 'supino', 0), isFalse);
      expect(editor.removeSet(session, 'supino', 0), session);
    });

    test('série feita não pode ser removida', () {
      var session = create({'peito'});
      session = editor.updateSet(session, 'supino', 2, reps: 8, weightKg: 60);
      session = editor.toggleSet(session, 'supino', 2, now);
      expect(editor.canRemoveSet(session, 'supino', 2), isFalse);
      expect(editor.removeSet(session, 'supino', 2), session);
    });
  });
}
