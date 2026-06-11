import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/jamaah/presentation/screens/edit_jamaah_screen.dart';
import '../../features/jamaah/presentation/screens/jamaah_detail_screen.dart';
import '../../features/jamaah/presentation/screens/jamaah_list_screen.dart';
import '../../features/jamaah/presentation/screens/tambah_jamaah_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import 'route_names.dart';
import 'route_paths.dart';

part 'app_router.g.dart';

// ---------------------------------------------------------------------------
// Router provider — watch auth state agar redirect reaktif
// ---------------------------------------------------------------------------
@riverpod
GoRouter appRouter(Ref ref) {
  // Watch auth state — router rebuild otomatis saat login/logout
  final authState = ref.watch(authProvider);
  final isLoggedIn = authState.value != null;

  return GoRouter(
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    refreshListenable: _AuthStateListenable(ref, authState),
    redirect: (BuildContext context, GoRouterState state) {
      final loggingIn = state.matchedLocation == RoutePaths.login;
      final onSplash = state.matchedLocation == RoutePaths.splash;

      // Selama di splash, biarkan lewat
      if (onSplash) return null;

      // Belum login dan bukan di halaman login → redirect ke login
      if (!isLoggedIn && !loggingIn) return RoutePaths.login;

      // Sudah login dan masih di login → redirect ke dashboard
      if (isLoggedIn && loggingIn) return RoutePaths.dashboard;

      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.dashboard,
        name: RouteNames.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.jamaahList,
        name: RouteNames.jamaahList,
        builder: (context, state) => const JamaahListScreen(),
      ),
      GoRoute(
        path: RoutePaths.tambahJamaah,
        name: RouteNames.tambahJamaah,
        builder: (context, state) => const TambahJamaahScreen(),
      ),
      GoRoute(
        path: RoutePaths.jamaahDetail,
        name: RouteNames.jamaahDetail,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return JamaahDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: RoutePaths.editJamaah,
        name: RouteNames.editJamaah,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return EditJamaahScreen(id: id);
        },
      ),
      GoRoute(
        path: RoutePaths.settings,
        name: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Listenable yang notify GoRouter saat auth state berubah
// ---------------------------------------------------------------------------
class _AuthStateListenable extends ChangeNotifier {
  _AuthStateListenable(Ref ref, AsyncValue initialState) {
    ref.listen<AsyncValue>(authProvider, (_, next) {
      notifyListeners();
    });
  }
}
