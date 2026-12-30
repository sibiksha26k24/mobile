import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/admin/presentation/pages/admin_dashboard_page.dart';
import '../../features/home/presentation/controllers/home_controller.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/issues/presentation/controllers/issues_controller.dart';
import '../../features/issues/presentation/pages/issues_page.dart';
import '../../features/marketplace/presentation/controllers/marketplace_controller.dart';
import '../../features/marketplace/presentation/pages/marketplace_page.dart';
import '../../features/services/presentation/controllers/services_controller.dart';
import '../../features/services/presentation/pages/services_page.dart';
import '../../features/shell/presentation/pages/app_shell.dart';
import '../auth/session_controller.dart';
import 'nav_destination_config.dart';

/// Builds the role-aware [GoRouter] powering Android and Web navigation.
class AppRouter {
  AppRouter({
    required SessionController sessionController,
    required VoidCallback onToggleTheme,
    String initialLocation = AppRoutes.home,
  }) : router = GoRouter(
          initialLocation: initialLocation,
          refreshListenable: sessionController,
          redirect: (context, state) {
            final location = state.matchedLocation;
            if (location == '/') return AppRoutes.home;
            if (location.startsWith(AppRoutes.admin) &&
                !sessionController.isAdmin) {
              return AppRoutes.home;
            }
            return null;
          },
          routes: [
            ShellRoute(
              builder: (context, state, child) {
                return AppShell(
                  location: state.matchedLocation,
                  onToggleTheme: onToggleTheme,
                  child: child,
                );
              },
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  pageBuilder: (context, state) => NoTransitionPage(
                    child: Consumer3<HomeController, MarketplaceController,
                        IssuesController>(
                      builder: (context, home, market, issues, _) => HomePage(
                        controller: home,
                        productCount: market.products.length,
                        openIssueCount: issues.openIssueCount,
                        onNavigateTab: (index) {
                          final items = AppNavigation.itemsFor(
                            context.read<SessionController>().role,
                          );
                          if (index >= 0 && index < items.length) {
                            context.go(items[index].path);
                          }
                        },
                      ),
                    ),
                  ),
                ),
                GoRoute(
                  path: AppRoutes.market,
                  pageBuilder: (context, state) => NoTransitionPage(
                    child: MarketplacePage(
                      controller: context.read<MarketplaceController>(),
                    ),
                  ),
                ),
                GoRoute(
                  path: AppRoutes.services,
                  pageBuilder: (context, state) => NoTransitionPage(
                    child: ServicesPage(
                      controller: context.read<ServicesController>(),
                    ),
                  ),
                ),
                GoRoute(
                  path: AppRoutes.reports,
                  pageBuilder: (context, state) => NoTransitionPage(
                    child: IssuesPage(
                      controller: context.read<IssuesController>(),
                    ),
                  ),
                ),
                GoRoute(
                  path: AppRoutes.admin,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: AdminDashboardPage(),
                  ),
                ),
              ],
            ),
          ],
        );

  final GoRouter router;

  void dispose() {
    router.dispose();
  }
}
