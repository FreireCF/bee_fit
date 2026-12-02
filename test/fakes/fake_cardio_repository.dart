import 'dart:async';

import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';

/// [CardioRepository] em memória para testes.
class FakeCardioRepository implements CardioRepository {
  FakeCardioRepository([List<CardioEntry>? initial]) : entries = [...?initial];

  final List<CardioEntry> entries;
  final _changes = StreamController<void>.broadcast();
  var _nextId = 1;

  @override
  Future<CardioEntry> addCardio(String uid, CardioEntry entry) async {
    final saved = entry.copyWith(id: 'c${_nextId++}');
    entries.add(saved);
    _changes.add(null);
    return saved;
  }

  List<CardioEntry> _between(DateTime start, DateTime end) =>
      entries
          .where((e) => !e.dateTime.isBefore(start) && e.dateTime.isBefore(end))
          .toList()
        ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  @override
  Stream<List<CardioEntry>> watchCardioBetween(
    String uid,
    DateTime start,
    DateTime end,
  ) async* {
    yield _between(start, end);
    yield* _changes.stream.map((_) => _between(start, end));
  }
}
