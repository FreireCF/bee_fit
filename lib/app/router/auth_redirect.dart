import 'app_routes.dart';

enum AuthStatus { loading, signedOut, profileLoading, needsProfile, ready }

String? authRedirect(AuthStatus status, String location) {
  final isPublic = AppRoutes.publicRoutes.contains(location);
  return switch (status) {
    AuthStatus.loading =>
      location == AppRoutes.splash ? null : AppRoutes.splash,
    AuthStatus.signedOut => isPublic ? null : AppRoutes.login,
    AuthStatus.profileLoading => null,
    AuthStatus.needsProfile =>
      location == AppRoutes.signupData ? null : AppRoutes.signupData,
    AuthStatus.ready =>
      isPublic || location == AppRoutes.splash ? AppRoutes.home : null,
  };
}
