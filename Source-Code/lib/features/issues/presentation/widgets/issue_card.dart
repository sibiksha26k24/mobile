import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/village_issue.dart';

/// Card representing a civic issue with status pill and community upvote action.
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
    final statusColor = switch (issue.status) {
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
            Row(
              children: [
                StatusBadge(label: issue.status.label, color: statusColor),
                const SizedBox(width: AppConstants.spaceSm),
                StatusBadge(
                  label: issue.category.label,
                  color: theme.colorScheme.primary,
                ),
                const Spacer(),
                Text(
                  Formatters.relativeTime(issue.reportedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm),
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
                  Icons.location_on_outlined,
                  size: 16,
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
                  icon: const Icon(Icons.thumb_up_outlined, size: 16),
                  label: Text('${issue.upvotes}'),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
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
