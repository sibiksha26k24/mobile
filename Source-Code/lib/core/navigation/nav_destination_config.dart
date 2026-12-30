import 'package:flutter/material.dart';

import '../auth/user_role.dart';

/// Named route paths used by GoRouter across Android and Web.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String market = '/market';
  static const String services = '/services';
  static const String reports = '/reports';
  static const String admin = '/admin';
}

/// Metadata describing a single navigation destination.
class AppNavItem {
  const AppNavItem({
    required this.path,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.adminOnly = false,
  });

  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool adminOnly;
}

/// Role-filtered navigation items shared by mobile bottom nav and web sidebar.
abstract final class AppNavigation {
  static const List<AppNavItem> allItems = [
    AppNavItem(
      path: AppRoutes.home,
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    AppNavItem(
      path: AppRoutes.market,
      label: 'Market',
      icon: Icons.storefront_outlined,
      selectedIcon: Icons.storefront_rounded,
    ),
    AppNavItem(
      path: AppRoutes.services,
      label: 'Services',
      icon: Icons.support_agent_outlined,
      selectedIcon: Icons.support_agent_rounded,
    ),
    AppNavItem(
      path: AppRoutes.reports,
      label: 'Reports',
      icon: Icons.report_problem_outlined,
      selectedIcon: Icons.report_problem_rounded,
    ),
    AppNavItem(
      path: AppRoutes.admin,
      label: 'Admin',
      icon: Icons.admin_panel_settings_outlined,
      selectedIcon: Icons.admin_panel_settings_rounded,
      adminOnly: true,
    ),
  ];

  static List<AppNavItem> itemsFor(UserRole role) {
    return allItems.where((item) => !item.adminOnly || role.isAdmin).toList();
  }

  static int indexForLocation(String location, UserRole role) {
    final items = itemsFor(role);
    final idx = items.indexWhere((item) => location.startsWith(item.path));
    return idx == -1 ? 0 : idx;
  }
}
