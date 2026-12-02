import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/clock.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_workout_repository.dart';
import '../../domain/active_session.dart';
import '../../domain/active_session_editor.dart';
import '../../domain/catalog.dart';
import '../../domain/workout_session.dart';
import 'workout_providers.dart';

part 'active_session_controller.g.dart';

/// Ações da sessão em andamento (spec §4.3). O estado indica o andamento
/// das ações demoradas (iniciar, finalizar, descartar).
///
/// Mantém uma cópia local da sessão: cada edição é aplicada nela na hora,
/// e a gravação no Firestore é feita em seguida. Reps e carga digitadas são
/// gravadas com um pequeno atraso, para não gravar a cada tecla.
@Riverpod(keepAlive: true)
class ActiveSessionController extends _$ActiveSessionController {
  static const Duration saveDelay = Duration(milliseconds: 600);

  ActiveSession? _current;
  Timer? _pendingSave;

  @override
  FutureOr<void> build() {
    ref.listen(activeSessionProvider, (_, next) {
      // Com gravação pendente, a cópia local é mais nova que o Firestore.
      if (_pendingSave == null && next.hasValue) _current = next.value;
    }, fireImmediately: true);
    ref.onDispose(() => _pendingSave?.cancel());
  }

  /// Sessão com as edições locais mais recentes.
  ActiveSession? get current =>
      _current ?? ref.read(activeSessionProvider).value;

  String get _uid {
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) throw const PermissionException();
    return uid;
  }

  Future<void> start(Set<String> groupIds) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      if (current != null) {
        throw const ValidationException('Já existe um treino em andamento.');
      }
      final catalog = await ref.read(catalogProvider.future);
      final session = ref
          .read(activeSessionEditorProvider)
          .create(
            catalog: catalog,
            groupIds: groupIds,
            now: ref.read(clockProvider)(),
          );
      _current = session;
      await ref
          .read(workoutRepositoryProvider)
          .saveActiveSession(_uid, session);
    });
  }

  /// Reps ou carga digitadas (gravação com atraso).
  void updateSet(
    String exerciseId,
    int index, {
    int? reps,
    double? weightKg,
    bool clearReps = false,
    bool clearWeight = false,
  }) {
    final session = current;
    if (session == null) return;
    _current = ref
        .read(activeSessionEditorProvider)
        .updateSet(
          session,
          exerciseId,
          index,
          reps: reps,
          weightKg: weightKg,
          clearReps: clearReps,
          clearWeight: clearWeight,
        );
    _pendingSave?.cancel();
    _pendingSave = Timer(saveDelay, _saveNow);
  }

  /// Marca ou desmarca a série. Retorna `false` se faltam reps ou carga.
  bool toggleSet(String exerciseId, int index) {
    final session = current;
    if (session == null) return false;
    final set = session.exercise(exerciseId)?.sets[index];
    if (set == null || (!set.done && !set.isFilled)) return false;
    _apply(
      (editor, s) =>
          editor.toggleSet(s, exerciseId, index, ref.read(clockProvider)()),
    );
    return true;
  }

  void addSet(String exerciseId) =>
      _apply((editor, s) => editor.addSet(s, exerciseId));

  void removeSet(String exerciseId, int index) =>
      _apply((editor, s) => editor.removeSet(s, exerciseId, index));

  void addExercise(Catalog catalog, Exercise exercise) =>
      _apply((editor, s) => editor.addExercise(catalog, s, exercise));

  Future<void> discard() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      _pendingSave?.cancel();
      _pendingSave = null;
      _current = null;
      await ref.read(workoutRepositoryProvider).deleteActiveSession(_uid);
    });
  }

  /// Finaliza a sessão e devolve a sessão gravada (ou `null` com erro no
  /// estado). Lança [ValidationException] se nenhuma série foi feita.
  Future<WorkoutSession?> finish() async {
    final session = current;
    if (session == null) return null;
    if (!session.hasAnyDoneSet) {
      throw const ValidationException(
        'Registre ao menos uma série para finalizar',
      );
    }
    state = const AsyncLoading();
    WorkoutSession? saved;
    state = await AsyncValue.guard(() async {
      _pendingSave?.cancel();
      _pendingSave = null;
      final uid = _uid;
      final repository = ref.read(workoutRepositoryProvider);
      final ids = [
        for (final e in session.exercises)
          if (e.doneCount > 0) e.exerciseId,
      ];
      final histories = await Future.wait(
        ids.map((id) => repository.sessionsWithExercise(uid, id)),
      );
      final finished = ref
          .read(sessionFinisherProvider)
          .finish(
            session: session,
            now: ref.read(clockProvider)(),
            previousByExercise: {
              for (var i = 0; i < ids.length; i++) ids[i]: histories[i],
            },
          );
      saved = await repository.finishSession(uid, finished);
      _current = null;
      ref.read(lastFinishedSessionProvider.notifier).set(saved!);
      for (final id in ids) {
        ref.invalidate(exerciseHistoryProvider(id));
      }
    });
    return saved;
  }

  void _apply(
    ActiveSession Function(ActiveSessionEditor editor, ActiveSession session)
    edit,
  ) {
    final session = current;
    if (session == null) return;
    _current = edit(ref.read(activeSessionEditorProvider), session);
    _saveNow();
  }

  void _saveNow() {
    _pendingSave?.cancel();
    _pendingSave = null;
    final session = _current;
    if (session == null) return;
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) return;
    ref.read(workoutRepositoryProvider).saveActiveSession(uid, session);
  }
}
