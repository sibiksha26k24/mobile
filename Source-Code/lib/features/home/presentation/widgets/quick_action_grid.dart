import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

/// Quick-action navigation tiles shown on the Home dashboard.
class QuickActionGrid extends StatelessWidget {
  const QuickActionGrid({
    super.key,
    required this.onOpenMarketplace,
    required this.onOpenServices,
    required this.onOpenIssues,
  });

  final VoidCallback onOpenMarketplace;
  final VoidCallback onOpenServices;
  final VoidCallback onOpenIssues;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickActionData(
        icon: Icons.storefront_rounded,
        title: 'Local Market',
        subtitle: 'Fresh produce & crafts',
        color: AppColors.primarySeed,
        onTap: onOpenMarketplace,
      ),
      _QuickActionData(
        icon: Icons.support_agent_rounded,
        title: 'Village Services',
        subtitle: 'Health, agri & helpdesk',
        color: AppColors.tertiaryAccent,
        onTap: onOpenServices,
      ),
      _QuickActionData(
        icon: Icons.report_problem_rounded,
        title: 'Civic Reports',
        subtitle: 'Track & report issues',
        color: AppColors.secondaryAccent,
        onTap: onOpenIssues,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        if (isWide) {
          return Row(
            children: [
              for (int i = 0; i < actions.length; i++) ...[
                Expanded(child: _QuickActionCard(data: actions[i])),
                if (i < actions.length - 1)
                  const SizedBox(width: AppConstants.spaceMd),
              ],
            ],
          );
        }
        return Column(
          children: [
            for (int i = 0; i < actions.length; i++) ...[
              _QuickActionCard(data: actions[i]),
              if (i < actions.length - 1)
                const SizedBox(height: AppConstants.spaceSm),
            ],
          ],
        );
      },
    );
  }
}

class _QuickActionData {
  const _QuickActionData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.data});

  final _QuickActionData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: data.onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                ),
                child: Icon(data.icon, color: data.color),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
