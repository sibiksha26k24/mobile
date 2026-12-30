import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/app_dependencies.dart';
import '../../../../core/utils/responsive.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../issues/presentation/pages/issues_page.dart';
import '../../../issues/presentation/widgets/report_issue_sheet.dart';
import '../../../marketplace/presentation/pages/marketplace_page.dart';
import '../../../services/presentation/pages/services_page.dart';

/// Adaptive shell supporting Android phones (NavigationBar) and Web/Tablets (NavigationRail).
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.dependencies,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final AppDependencies dependencies;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<NavigationDestination> _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.storefront_outlined),
      selectedIcon: Icon(Icons.storefront_rounded),
      label: 'Market',
    ),
    NavigationDestination(
      icon: Icon(Icons.support_agent_outlined),
      selectedIcon: Icon(Icons.support_agent_rounded),
      label: 'Services',
    ),
    NavigationDestination(
      icon: Icon(Icons.report_problem_outlined),
      selectedIcon: Icon(Icons.report_problem_rounded),
      label: 'Reports',
    ),
  ];

  void _navigateTo(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  Future<void> _openReportIssueSheet() async {
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => ReportIssueSheet(
        controller: widget.dependencies.issuesController,
      ),
    );
    if (submitted == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Issue submitted! Check the Reports tab to track status.'),
        ),
      );
      setState(() => _selectedIndex = 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizeClass = Responsive.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeIcon =
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined;

    final pages = [
      ListenableBuilder(
        listenable: Listenable.merge([
          widget.dependencies.marketplaceController,
          widget.dependencies.issuesController,
        ]),
        builder: (context, _) => HomePage(
          controller: widget.dependencies.homeController,
          productCount: widget.dependencies.marketplaceController.products.length,
          openIssueCount: widget.dependencies.issuesController.openIssueCount,
          onNavigateTab: _navigateTo,
        ),
      ),
      MarketplacePage(controller: widget.dependencies.marketplaceController),
      ServicesPage(controller: widget.dependencies.servicesController),
      IssuesPage(controller: widget.dependencies.issuesController),
    ];

    final content = IndexedStack(
      index: _selectedIndex,
      children: pages,
    );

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(AppConstants.appName),
                  Text(
                    AppConstants.villageName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: widget.onToggleTheme,
              icon: Icon(themeIcon),
            ),
          ],
        ),
        body: content,
        floatingActionButton: _selectedIndex == 3
            ? FloatingActionButton.extended(
                onPressed: _openReportIssueSheet,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Report'),
              )
            : null,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _navigateTo,
          destinations: _destinations,
        ),
      );
    }

    final extended = sizeClass == ScreenSizeClass.expanded;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: extended,
            minExtendedWidth: 256,
            selectedIndex: _selectedIndex,
            onDestinationSelected: _navigateTo,
            leading: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.spaceMd,
                AppConstants.spaceLg,
                AppConstants.spaceMd,
                AppConstants.spaceMd,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(AppConstants.radiusSm),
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
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: AppConstants.spaceLg),
                  child: extended
                      ? OutlinedButton.icon(
                          onPressed: widget.onToggleTheme,
                          icon: Icon(themeIcon, size: 18),
                          label: Text(isDark ? 'Light Mode' : 'Dark Mode'),
                        )
                      : IconButton(
                          tooltip: 'Toggle theme',
                          onPressed: widget.onToggleTheme,
                          icon: Icon(themeIcon),
                        ),
                ),
              ),
            ),
            destinations: [
              for (final d in _destinations)
                NavigationRailDestination(
                  icon: d.icon,
                  selectedIcon: d.selectedIcon,
                  label: Text(d.label),
                ),
            ],
          ),
          VerticalDivider(
            width: 1,
            color: Theme.of(context).colorScheme.outlineVariant.withOpacity(0.6),
          ),
          Expanded(child: content),
        ],
      ),
      floatingActionButton: _selectedIndex == 3
          ? FloatingActionButton.extended(
              onPressed: _openReportIssueSheet,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Report Issue'),
            )
          : null,
    );
  }
}
