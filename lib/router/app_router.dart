import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/auth_models.dart';
import '../pages/auth/sign_in_page.dart';
import '../pages/home/home_shell_page.dart';
import '../pages/home/tabs/bookings_tab.dart';
import '../pages/home/tabs/customers_tab.dart';
import '../pages/home/tabs/overview_tab.dart';
import '../pages/home/tabs/profile_tab.dart';
import '../pages/invoices/invoices_page.dart';
import '../pages/settings/settings_page.dart';
import '../providers/providers.dart';

abstract final class AppRoutes {
  static const String signIn = '/signin';
  static const String overview = '/';
  static const String bookings = '/bookings';
  static const String customers = '/customers';
  static const String profile = '/profile';

  // Secondary pages
  static const String invoices = '/invoices';
  static const String settings = '/settings';

  static const List<String> tabPaths = <String>[
    overview,
    bookings,
    customers,
    profile,
  ];
}

class _SessionRefreshListenable extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((Ref ref) {
  final refreshListenable = _SessionRefreshListenable();
  ref.listen<AuthSession?>(sessionProvider, (_, _) {
    refreshListenable.refresh();
  });
  ref.onDispose(refreshListenable.dispose);

  final savedTab = ref.read(homeTabProvider);
  final initialTabPath =
      (savedTab >= 0 && savedTab < AppRoutes.tabPaths.length)
          ? AppRoutes.tabPaths[savedTab]
          : AppRoutes.overview;

  final router = GoRouter(
    initialLocation: initialTabPath,
    refreshListenable: refreshListenable,
    redirect: (BuildContext context, GoRouterState state) {
      final session = ref.read(sessionProvider);
      final isSigningIn = state.matchedLocation == AppRoutes.signIn;
      if (session == null) {
        return isSigningIn ? null : AppRoutes.signIn;
      }
      if (isSigningIn) {
        return initialTabPath;
      }
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.signIn,
        builder: (BuildContext context, GoRouterState state) =>
            const SignInPage(),
      ),
      GoRoute(
        path: AppRoutes.invoices,
        builder: (BuildContext context, GoRouterState state) =>
            const InvoicesPage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (BuildContext context, GoRouterState state) =>
            const SettingsPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) {
          return HomeShellPage(navigationShell: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.overview,
                builder: (BuildContext context, GoRouterState state) =>
                    const OverviewTab(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.bookings,
                builder: (BuildContext context, GoRouterState state) =>
                    const BookingsTab(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.customers,
                builder: (BuildContext context, GoRouterState state) =>
                    const CustomersTab(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.profile,
                builder: (BuildContext context, GoRouterState state) =>
                    const ProfileTab(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) => Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Route not found: ${state.uri}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go(AppRoutes.overview),
                child: const Text('Go to Overview'),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  ref.onDispose(router.dispose);
  return router;
});
