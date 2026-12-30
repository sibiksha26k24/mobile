import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/community_announcement.dart';
import '../controllers/home_controller.dart';
import '../widgets/announcement_card.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/village_hero_banner.dart';

/// Home dashboard page for VillageZone.
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.controller,
    required this.productCount,
    required this.openIssueCount,
    required this.onNavigateTab,
  });

  final HomeController controller;
  final int productCount;
  final int openIssueCount;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.isLoading && controller.allAnnouncements.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage != null &&
            controller.allAnnouncements.isEmpty) {
          return ErrorStateView(
            message: controller.errorMessage!,
            onRetry: controller.load,
          );
        }

        final items = controller.announcements;

        return RefreshIndicator(
          onRefresh: controller.load,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(padding),
            child: CenteredContent(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VillageHeroBanner(
                    announcementCount: controller.allAnnouncements.length,
                    productCount: productCount,
                    openIssueCount: openIssueCount,
                    onReportIssue: () => onNavigateTab(3),
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  const SectionHeader(
                    title: 'Explore VillageZone',
                    subtitle: 'Simple shortcuts to market, services, and reports',
                    icon: Icons.explore_rounded,
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  QuickActionGrid(
                    onOpenMarketplace: () => onNavigateTab(1),
                    onOpenServices: () => onNavigateTab(2),
                    onOpenIssues: () => onNavigateTab(3),
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  const SectionHeader(
                    title: 'Community Notices',
                    subtitle: 'Official updates from Panchayat and local offices',
                    icon: Icons.campaign_rounded,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: const Text('All'),
                          selected: controller.selectedPriority == null,
                          onSelected: (_) => controller.filterByPriority(null),
                        ),
                        const SizedBox(width: AppConstants.spaceSm),
                        FilterChip(
                          label: const Text('Urgent'),
                          selected: controller.selectedPriority ==
                              AnnouncementPriority.urgent,
                          onSelected: (_) => controller
                              .filterByPriority(AnnouncementPriority.urgent),
                        ),
                        const SizedBox(width: AppConstants.spaceSm),
                        FilterChip(
                          label: const Text('Events'),
                          selected: controller.selectedPriority ==
                              AnnouncementPriority.event,
                          onSelected: (_) => controller
                              .filterByPriority(AnnouncementPriority.event),
                        ),
                        const SizedBox(width: AppConstants.spaceSm),
                        FilterChip(
                          label: const Text('Notices'),
                          selected: controller.selectedPriority ==
                              AnnouncementPriority.normal,
                          onSelected: (_) => controller
                              .filterByPriority(AnnouncementPriority.normal),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  if (items.isEmpty)
                    EmptyStateView(
                      icon: Icons.notifications_none_rounded,
                      title: 'No notices in this filter',
                      message: 'Switch back to All to view every village announcement.',
                      actionLabel: 'Show All',
                      onAction: () => controller.filterByPriority(null),
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth >= 820) {
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: items.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: AppConstants.spaceMd,
                              mainAxisSpacing: AppConstants.spaceMd,
                              mainAxisExtent: 236,
                            ),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return AnnouncementCard(
                                announcement: item,
                                onTap: () => _showAnnouncementDialog(context, item),
                              );
                            },
                          );
                        }
                        return Column(
                          children: [
                            for (int i = 0; i < items.length; i++) ...[
                              AnnouncementCard(
                                announcement: items[i],
                                onTap: () =>
                                    _showAnnouncementDialog(context, items[i]),
                              ),
                              if (i < items.length - 1)
                                const SizedBox(height: AppConstants.spaceSm),
                            ],
                          ],
                        );
                      },
                    ),
                  const SizedBox(height: AppConstants.spaceXl),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showAnnouncementDialog(
    BuildContext context,
    CommunityAnnouncement announcement,
  ) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(announcement.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${announcement.author} • ${Formatters.shortDate(announcement.publishedAt)}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Text(announcement.body),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
