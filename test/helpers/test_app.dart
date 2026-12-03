import 'package:bee_fit/app/app.dart';
import 'package:bee_fit/app/router/app_router.dart';
import 'package:bee_fit/core/services/clock.dart';
import 'package:bee_fit/core/services/image_picker_service.dart';
import 'package:bee_fit/core/services/notification_service.dart';
import 'package:bee_fit/features/auth/data/firebase_auth_repository.dart';
import 'package:bee_fit/features/meals/data/anthropic_meal_analysis_repository.dart';
import 'package:bee_fit/features/meals/data/firestore_meal_repository.dart';
import 'package:bee_fit/features/profile/data/firestore_profile_repository.dart';
import 'package:bee_fit/features/workout/data/asset_catalog_repository.dart';
import 'package:bee_fit/features/workout/data/firestore_cardio_repository.dart';
import 'package:bee_fit/features/workout/data/firestore_workout_repository.dart';
import 'package:bee_fit/features/workout/domain/workout_repositories.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../fakes/fake_auth_repository.dart';
import '../fakes/fake_cardio_repository.dart';
import '../fakes/fake_image_picker_service.dart';
import '../fakes/fake_meal_repositories.dart';
import '../fakes/fake_notification_service.dart';
import '../fakes/fake_profile_repository.dart';
import '../fakes/fake_workout_repository.dart';
import '../fakes/test_catalog.dart';

/// "Agora" fixo dos testes.
final DateTime testNow = DateTime(2026, 9, 28, 10);

/// App completo com repositórios falsos.
class TestApp {
  TestApp({
    FakeAuthRepository? auth,
    FakeProfileRepository? profiles,
    FakeWorkoutRepository? workouts,
    CatalogRepository? catalog,
    FakeCardioRepository? cardio,
    FakeMealRepository? meals,
    FakeMealAnalysisRepository? analysis,
    FakeNotificationService? notifications,
  }) : auth = auth ?? FakeAuthRepository(),
       notifications = notifications ?? FakeNotificationService(),
       meals = meals ?? FakeMealRepository(),
       analysis = analysis ?? FakeMealAnalysisRepository(),
       picker = FakeImagePickerService(),
       cardio = cardio ?? FakeCardioRepository(),
       profiles = profiles ?? FakeProfileRepository(),
       workouts = workouts ?? FakeWorkoutRepository(),
       catalog = catalog ?? FakeCatalogRepository();

  /// Logado com [FakeAuthRepository.defaultUser] e com perfil.
  factory TestApp.signedIn({
    FakeWorkoutRepository? workouts,
    CatalogRepository? catalog,
    FakeCardioRepository? cardio,
    FakeMealRepository? meals,
    FakeMealAnalysisRepository? analysis,
    FakeNotificationService? notifications,
  }) => TestApp(
    auth: FakeAuthRepository(signedInAs: FakeAuthRepository.defaultUser),
    profiles: FakeProfileRepository({
      FakeAuthRepository.defaultUser.uid: sampleProfile(),
    }),
    workouts: workouts,
    catalog: catalog,
    cardio: cardio,
    meals: meals,
    analysis: analysis,
    notifications: notifications,
  );

  final FakeAuthRepository auth;
  final FakeProfileRepository profiles;
  final FakeWorkoutRepository workouts;
  final CatalogRepository catalog;
  final FakeCardioRepository cardio;
  final FakeMealRepository meals;
  final FakeMealAnalysisRepository analysis;
  final FakeImagePickerService picker;
  final FakeNotificationService notifications;
  late ProviderContainer container;

  GoRouter get router => container.read(appRouterProvider);

  String get location => router.state.uri.toString();

  List<Override> overrides() => [
    authRepositoryProvider.overrideWithValue(auth),
    profileRepositoryProvider.overrideWithValue(profiles),
    workoutRepositoryProvider.overrideWithValue(workouts),
    catalogRepositoryProvider.overrideWithValue(catalog),
    cardioRepositoryProvider.overrideWithValue(cardio),
    mealRepositoryProvider.overrideWithValue(meals),
    mealAnalysisRepositoryProvider.overrideWithValue(analysis),
    imagePickerServiceProvider.overrideWithValue(picker),
    notificationServiceProvider.overrideWithValue(notifications),
    clockProvider.overrideWithValue(() => testNow),
  ];

  /// Sobe o app e, se [start] for dado, navega para lá.
  ///
  /// Use [settle] `false` quando a tela final tem animação infinita
  /// (ex.: Splash com indicador de carregamento).
  Future<void> pump(
    WidgetTester tester, {
    String? start,
    bool settle = true,
  }) async {
    await initializeDateFormatting('pt_BR');
    container = ProviderContainer(
      overrides: overrides(),
      // Sem nova tentativa automática: o erro aparece na hora.
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const BeeFitApp()),
    );
    if (!settle) {
      await tester.pump();
      return;
    }
    await tester.pumpAndSettle();
    if (start != null) {
      router.go(start);
      await tester.pumpAndSettle();
    }
  }
}
