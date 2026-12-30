import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/village_issue.dart';
import '../controllers/issues_controller.dart';
import '../widgets/issue_card.dart';
import '../widgets/report_issue_sheet.dart';

/// Civic issues tracking and reporting page.
class IssuesPage extends StatelessWidget {
  const IssuesPage({
    super.key,
    required this.controller,
  });

  final IssuesController controller;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final items = controller.issues;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: CenteredContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Civic Reports',
                  subtitle: 'Report water, road, power, or sanitation issues across wards',
                  icon: Icons.report_problem_rounded,
                  actionLabel: 'Report Issue',
                  onAction: () => openReportSheet(context),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: Text('All (${controller.allIssues.length})'),
                        selected: controller.selectedStatus == null,
                        onSelected: (_) => controller.filterByStatus(null),
                      ),
                      for (final status in IssueStatus.values) ...[
                        const SizedBox(width: AppConstants.spaceSm),
                        FilterChip(
                          label: Text(status.label),
                          selected: controller.selectedStatus == status,
                          onSelected: (_) => controller.filterByStatus(status),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                if (controller.isLoading && controller.allIssues.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(AppConstants.spaceXl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (controller.errorMessage != null)
                  ErrorStateView(
                    message: controller.errorMessage!,
                    onRetry: controller.load,
                  )
                else if (items.isEmpty)
                  EmptyStateView(
                    icon: Icons.task_alt_rounded,
                    title: 'No issues in this status',
                    message: 'Switch filters or submit a new report if something needs attention.',
                    actionLabel: 'Show All',
                    onAction: () => controller.filterByStatus(null),
                  )
                else
                  Column(
                    children: [
                      for (int i = 0; i < items.length; i++) ...[
                        IssueCard(
                          issue: items[i],
                          onUpvote: () => controller.upvote(items[i].id),
                        ),
                        if (i < items.length - 1)
                          const SizedBox(height: AppConstants.spaceSm),
                      ],
                    ],
                  ),
                const SizedBox(height: AppConstants.spaceXl),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> openReportSheet(BuildContext context) async {
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => ReportIssueSheet(controller: controller),
    );
    if (submitted == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thank you! Your civic issue report has been posted.'),
        ),
      );
    }
  }
}
