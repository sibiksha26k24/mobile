import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

/// Large, friendly quick-action cards with clear icons for effortless tapping.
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
        subtitle: 'Buy fresh farm produce',
        color: AppColors.primarySeed,
        onTap: onOpenMarketplace,
      ),
      _QuickActionData(
        icon: Icons.local_hospital_rounded,
        title: 'Village Services',
        subtitle: 'Clinics, agri & offices',
        color: AppColors.tertiaryAccent,
        onTap: onOpenServices,
      ),
      _QuickActionData(
        icon: Icons.report_problem_rounded,
        title: 'Civic Reports',
        subtitle: 'Report water & road issues',
        color: AppColors.secondaryAccent,
        onTap: onOpenIssues,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 680) {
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
    final isDark = theme.brightness == Brightness.dark;
    final accent = isDark ? Color.lerp(data.color, Colors.white, 0.35)! : data.color;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: data.onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: accent.withOpacity(isDark ? 0.2 : 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(data.icon, size: 28, color: accent),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 3),
                    Text(
                      data.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
