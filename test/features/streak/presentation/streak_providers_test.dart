import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/meals/data/firestore_meal_repository.dart';
import 'package:bee_fit/features/streak/presentation/providers/streak_providers.dart';
import 'package:bee_fit/features/workout/data/firestore_cardio_repository.dart';
import 'package:bee_fit/features/workout/data/firestore_workout_repository.dart';
import 'package:bee_fit/features/workout/domain/cardio_entry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../fakes/fake_auth_repository.dart';
import '../../../fakes/fake_cardio_repository.dart';
import '../../../fakes/fake_meal_repositories.dart';
import '../../../fakes/fake_workout_repository.dart';
import '../../../fakes/sample_sessions.dart';
import '../../../helpers/test_app.dart';

void main() {
  late FakeMealRepository meals;
  late FakeCardioRepository cardio;
  late FakeWorkoutRepository workouts;
  late ProviderContainer container;
  const uid = 'u1';

  setUp(() {
    meals = FakeMealRepository();
    cardio = FakeCardioRepository();
    workouts = FakeWorkoutRepository();
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
        ),
        mealRepositoryProvider.overrideWithValue(meals),
        cardioRepositoryProvider.overrideWithValue(cardio),
        workoutRepositoryProvider.overrideWithValue(workouts),
        clockProvider.overrideWithValue(() => testNow),
      ],
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
  });

  Future<int> streak() async {
    final sub = container.listen(currentStreakProvider, (_, _) {});
    addTearDown(sub.close);
    await container.pump();
    return container.read(currentStreakProvider.future);
  }

  test('soma refeições, sessões finalizadas e cardio', () async {
    // testNow = 28/09/2026 10:00.
    meals.meals.add(sampleMeal('m1', DateTime(2026, 9, 28, 8)));
    workouts.sessions.add(
      sampleSession('s1', DateTime(2026, 9, 27, 19), {
        'supino': [(10, 60)],
      }),
    );
    cardio.entries.add(
      CardioEntry(
        id: 'c1',
        modalityId: 'corrida',
        dateTime: DateTime(2026, 9, 26, 7),
        durationMin: 30,
        estimatedKcal: 300,
      ),
    );
    expect(await streak(), 3);
  });

  test('a sessão conta no dia em que começou', () async {
    // Começou ontem às 23:30 e terminou hoje às 00:30.
    workouts.sessions.add(
      sampleSession('s1', DateTime(2026, 9, 27, 23, 30), {
        'supino': [(10, 60)],
      }),
    );
    expect(await streak(), 1);
  });

  test('recalcula na hora quando um registro é salvo', () async {
    meals.meals.add(sampleMeal('m1', DateTime(2026, 9, 27, 12)));
    expect(await streak(), 1);

    await meals.addMeal(uid, sampleMeal('', DateTime(2026, 9, 28, 9)));
    await container.pump();
    expect(await container.read(currentStreakProvider.future), 2);
  });
}
