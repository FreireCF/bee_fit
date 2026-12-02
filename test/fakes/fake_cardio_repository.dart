import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';

/// [CardioRepository] em memória para testes.
class FakeCardioRepository implements CardioRepository {
  final List<CardioEntry> entries = [];
  var _nextId = 1;

  @override
  Future<CardioEntry> addCardio(String uid, CardioEntry entry) async {
    final saved = entry.copyWith(id: 'c${_nextId++}');
    entries.add(saved);
    return saved;
  }
}
