import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/auth/session_controller.dart';
import '../../../../core/auth/user_role.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../home/presentation/controllers/home_controller.dart';
import '../../../issues/domain/entities/village_issue.dart';
import '../../../issues/presentation/controllers/issues_controller.dart';
import '../../../marketplace/presentation/controllers/marketplace_controller.dart';
import '../../../services/presentation/controllers/services_controller.dart';

/// Admin-only Panchayat dashboard for overview metrics and issue moderation.
class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final home = context.watch<HomeController>();
    final market = context.watch<MarketplaceController>();
    final services = context.watch<ServicesController>();
    final issues = context.watch<IssuesController>();
    final session = context.watch<SessionController>();

    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: CenteredContent(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Admin Dashboard',
              subtitle:
                  'Manage civic reports and review village activity across wards',
              icon: Icons.admin_panel_settings_rounded,
              actionLabel: 'Switch to Resident',
              onAction: () => session.setRole(UserRole.user),
            ),
            const SizedBox(height: AppConstants.spaceMd),
            _RoleInfoBanner(),
            const SizedBox(height: AppConstants.spaceLg),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount:
                  Responsive.of(context) == ScreenSizeClass.compact ? 2 : 4,
              crossAxisSpacing: AppConstants.spaceMd,
              mainAxisSpacing: AppConstants.spaceMd,
              childAspectRatio:
                  Responsive.of(context) == ScreenSizeClass.compact ? 1.35 : 1.55,
              children: [
                _MetricCard(
                  icon: Icons.campaign_rounded,
                  label: 'Notices',
                  value: '${home.allAnnouncements.length}',
                  color: AppColors.primarySeed,
                ),
                _MetricCard(
                  icon: Icons.storefront_rounded,
                  label: 'Listings',
                  value: '${market.products.length}',
                  color: AppColors.secondaryAccent,
                ),
                _MetricCard(
                  icon: Icons.pending_actions_rounded,
                  label: 'Open Issues',
                  value: '${issues.openIssueCount}',
                  color: AppColors.danger,
                ),
                _MetricCard(
                  icon: Icons.support_agent_rounded,
                  label: 'Services',
                  value: '${services.services.length}',
                  color: AppColors.tertiaryAccent,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceLg),
            const SectionHeader(
              title: 'Issue Moderation Queue',
              subtitle: 'Update status to keep villagers informed in real time',
              icon: Icons.rule_rounded,
            ),
            const SizedBox(height: AppConstants.spaceMd),
            for (final issue in issues.allIssues) ...[
              _ModerationCard(
                issue: issue,
                onStatusChanged: (nextStatus) {
                  issues.updateStatus(issue.id, nextStatus);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Updated "${issue.title}" to ${nextStatus.label}.',
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppConstants.spaceSm),
            ],
            const SizedBox(height: AppConstants.spaceXl),
          ],
        ),
      ),
    );
  }
}

class _RoleInfoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spaceMd),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withOpacity(0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.verified_user_rounded, color: colorScheme.primary),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Text(
              'Signed in with Admin view. Normal Resident accounts are '
              'automatically redirected from /admin to /home.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? Color.lerp(color, Colors.white, 0.35)! : color;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: accent, size: 24),
            const Spacer(),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(color: accent),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModerationCard extends StatelessWidget {
  const _ModerationCard({
    required this.issue,
    required this.onStatusChanged,
  });

  final VillageIssue issue;
  final ValueChanged<IssueStatus> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (issue.status) {
      IssueStatus.open => AppColors.danger,
      IssueStatus.inProgress => AppColors.warning,
      IssueStatus.resolved => AppColors.success,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppConstants.spaceSm,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                StatusBadge(label: issue.status.label, color: color),
                StatusBadge(
                  label: issue.ward,
                  color: theme.colorScheme.primary,
                ),
                Text(
                  Formatters.relativeTime(issue.reportedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(issue.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Reported by ${issue.reporterName} • ${issue.upvotes} supporters',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Wrap(
              spacing: AppConstants.spaceSm,
              runSpacing: AppConstants.spaceSm,
              children: [
                for (final status in IssueStatus.values)
                  ChoiceChip(
                    label: Text(status.label),
                    selected: issue.status == status,
                    onSelected: (selected) {
                      if (selected && issue.status != status) {
                        onStatusChanged(status);
                      }
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
