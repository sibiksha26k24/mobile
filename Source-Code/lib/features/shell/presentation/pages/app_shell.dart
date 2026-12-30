import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/auth/session_controller.dart';
import '../../../../core/auth/user_role.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/navigation/nav_destination_config.dart';
import '../../../../core/utils/responsive.dart';
import '../../../issues/presentation/controllers/issues_controller.dart';
import '../../../issues/presentation/widgets/report_issue_sheet.dart';

/// Adaptive navigation shell rendering role-aware Mobile Bottom NavigationBar
/// on phones and a Web Sidebar (NavigationRail) on tablets and desktop browsers.
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.location,
    required this.onToggleTheme,
    required this.child,
  });

  final String location;
  final VoidCallback onToggleTheme;
  final Widget child;

  Future<void> _openReportIssueSheet(BuildContext context) async {
    final issuesController = context.read<IssuesController>();
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => ReportIssueSheet(controller: issuesController),
    );
    if (submitted == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Issue submitted! Check Reports to track status.'),
        ),
      );
      context.go(AppRoutes.reports);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final items = AppNavigation.itemsFor(session.role);
    final selectedIndex = AppNavigation.indexForLocation(location, session.role);
    final isReportsRoute = location.startsWith(AppRoutes.reports);
    final sizeClass = Responsive.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeIcon =
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined;

    void onDestinationSelected(int index) {
      if (index >= 0 && index < items.length) {
        context.go(items[index].path);
      }
    }

    if (sizeClass == ScreenSizeClass.compact) {
      return Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.eco_rounded,
                  size: 22,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      AppConstants.appName,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      session.role.displayTitle,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            _RolePopupButton(session: session),
            IconButton(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: onToggleTheme,
              icon: Icon(themeIcon),
            ),
          ],
        ),
        body: child,
        floatingActionButton: isReportsRoute
            ? FloatingActionButton.extended(
                onPressed: () => _openReportIssueSheet(context),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Report'),
              )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: [
            for (final item in items)
              NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
          ],
        ),
      );
    }

    final extended = sizeClass == ScreenSizeClass.expanded;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: extended,
            minExtendedWidth: 262,
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            leading: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.spaceMd,
                AppConstants.spaceLg,
                AppConstants.spaceMd,
                AppConstants.spaceMd,
              ),
              child: Column(
                crossAxisAlignment: extended
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.eco_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      if (extended) ...[
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              AppConstants.appName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              AppConstants.villageName,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  if (extended) ...[
                    const SizedBox(height: AppConstants.spaceMd),
                    _SidebarRoleSwitcher(session: session),
                  ],
                ],
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: AppConstants.spaceLg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!extended) ...[
                        _RolePopupButton(session: session),
                        const SizedBox(height: AppConstants.spaceSm),
                      ],
                      if (extended)
                        OutlinedButton.icon(
                          onPressed: onToggleTheme,
                          icon: Icon(themeIcon, size: 18),
                          label: Text(isDark ? 'Light Mode' : 'Dark Mode'),
                        )
                      else
                        IconButton(
                          tooltip: isDark
                              ? 'Switch to light mode'
                              : 'Switch to dark mode',
                          onPressed: onToggleTheme,
                          icon: Icon(themeIcon),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            destinations: [
              for (final item in items)
                NavigationRailDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: Text(item.label),
                ),
            ],
          ),
          VerticalDivider(
            width: 1,
            color: Theme.of(context).colorScheme.outlineVariant.withOpacity(0.7),
          ),
          Expanded(child: child),
        ],
      ),
      floatingActionButton: isReportsRoute
          ? FloatingActionButton.extended(
              onPressed: () => _openReportIssueSheet(context),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Report Issue'),
            )
          : null,
    );
  }
}

class _RolePopupButton extends StatelessWidget {
  const _RolePopupButton({required this.session});

  final SessionController session;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<UserRole>(
      tooltip: 'Switch role (${session.role.shortLabel})',
      initialValue: session.role,
      icon: Icon(
        session.isAdmin
            ? Icons.admin_panel_settings_rounded
            : Icons.person_outline_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      onSelected: (role) {
        session.setRole(role);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Switched view to ${role.displayTitle}.'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      itemBuilder: (context) => [
        for (final role in UserRole.values)
          PopupMenuItem<UserRole>(
            value: role,
            child: Row(
              children: [
                Icon(
                  role.isAdmin
                      ? Icons.admin_panel_settings_rounded
                      : Icons.person_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(role.displayTitle),
              ],
            ),
          ),
      ],
    );
  }
}

class _SidebarRoleSwitcher extends StatelessWidget {
  const _SidebarRoleSwitcher({required this.session});

  final SessionController session;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final role in UserRole.values)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: ChoiceChip(
                label: Text(role.shortLabel),
                selected: session.role == role,
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                onSelected: (selected) {
                  if (selected) session.setRole(role);
                },
              ),
            ),
        ],
      ),
    );
  }
}
