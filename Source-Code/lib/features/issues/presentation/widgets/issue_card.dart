import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/village_issue.dart';

/// High-contrast civic issue card with clear status stripe and support button.
class IssueCard extends StatelessWidget {
  const IssueCard({
    super.key,
    required this.issue,
    required this.onUpvote,
  });

  final VillageIssue issue;
  final VoidCallback onUpvote;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (statusColor, statusIcon) = switch (issue.status) {
      IssueStatus.open => (AppColors.danger, Icons.error_outline_rounded),
      IssueStatus.inProgress => (AppColors.warning, Icons.engineering_rounded),
      IssueStatus.resolved => (AppColors.success, Icons.check_circle_outline_rounded),
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: statusColor, width: 5),
          ),
        ),
        padding: const EdgeInsets.all(AppConstants.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppConstants.spaceSm,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                StatusBadge(
                  label: issue.status.label,
                  color: statusColor,
                  icon: statusIcon,
                ),
                StatusBadge(
                  label: issue.category.label,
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
            const SizedBox(height: 10),
            Text(issue.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              issue.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 17,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '${issue.ward} • ${issue.reporterName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spaceSm),
                OutlinedButton.icon(
                  onPressed: onUpvote,
                  icon: const Icon(Icons.thumb_up_outlined, size: 17),
                  label: Text('Support (${issue.upvotes})'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
