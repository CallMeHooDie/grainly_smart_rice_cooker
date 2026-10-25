import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grainly/core/router/navigator_keys.dart';
import 'package:grainly/features/cooker/presentation/pages/cooker_page.dart';
import 'package:grainly/features/home/presentation/pages/home_page.dart';
import 'package:grainly/features/programs/presentation/pages/programs_page.dart';
import 'package:grainly/features/settings/presentation/pages/settings_page.dart';
import 'package:grainly/features/shell/presentation/pages/app_shell.dart';
import 'package:grainly/features/splash/presentation/pages/splash_page.dart';
import 'package:grainly/features/stats/presentation/pages/stats_page.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/home';
  static const String programs = '/programs';
  static const String stats = '/stats';
  static const String settings = '/settings';
  static const String cooker = '/cooker';
}

abstract final class AppRouter {
  static GoRouter create() {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: AppRoutes.splash,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return AppShell(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (context, state) => const HomePage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.programs,
                  builder: (context, state) => const ProgramsPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.stats,
                  builder: (context, state) => const StatsPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  builder: (context, state) => const SettingsPage(),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.cooker,
          pageBuilder: (context, state) {
            return CustomTransitionPage<void>(
              key: state.pageKey,
              child: const CookerPage(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                final curved = CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                );
                return FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.06),
                      end: Offset.zero,
                    ).animate(curved),
                    child: child,
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
