import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/firestore_cardio_repository.dart';
import '../../domain/cardio_entry.dart';

part 'cardio_providers.g.dart';

/// Cardio do usuário logado com `dataHora` em [start, end).
@riverpod
Stream<List<CardioEntry>> cardioBetween(Ref ref, DateTime start, DateTime end) {
  final uid = ref.watch(authStateProvider.select((auth) => auth.value?.uid));
  if (uid == null) return Stream.value(const []);
  return ref
      .watch(cardioRepositoryProvider)
      .watchCardioBetween(uid, start, end);
}
