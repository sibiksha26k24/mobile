import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_state_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/village_service.dart';
import '../controllers/services_controller.dart';
import '../widgets/service_card.dart';

/// Village services directory page with search, category filter, and emergency highlight.
class ServicesPage extends StatelessWidget {
  const ServicesPage({
    super.key,
    required this.controller,
  });

  final ServicesController controller;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: CenteredContent(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Village Services',
                  subtitle: 'Verified local contacts for health, farming, utilities, and governance',
                  icon: Icons.support_agent_rounded,
                ),
                const SizedBox(height: AppConstants.spaceMd),
                _EmergencyBanner(),
                const SizedBox(height: AppConstants.spaceMd),
                TextField(
                  onChanged: controller.updateSearch,
                  decoration: const InputDecoration(
                    hintText: 'Search clinics, officers, locations...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: controller.selectedCategory == null,
                        onSelected: (_) => controller.selectCategory(null),
                      ),
                      for (final category in ServiceCategory.values) ...[
                        const SizedBox(width: AppConstants.spaceSm),
                        FilterChip(
                          label: Text(category.label),
                          selected: controller.selectedCategory == category,
                          onSelected: (_) => controller.selectCategory(category),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                if (controller.isLoading && controller.services.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(AppConstants.spaceXl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (controller.errorMessage != null)
                  ErrorStateView(
                    message: controller.errorMessage!,
                    onRetry: controller.load,
                  )
                else if (controller.services.isEmpty)
                  EmptyStateView(
                    icon: Icons.support_agent_outlined,
                    title: 'No services found',
                    message: 'Clear your filters to see the full village directory.',
                    actionLabel: 'Reset Filters',
                    onAction: controller.clearFilters,
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.services.length,
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 420,
                      mainAxisExtent: 248,
                      crossAxisSpacing: AppConstants.spaceMd,
                      mainAxisSpacing: AppConstants.spaceMd,
                    ),
                    itemBuilder: (context, index) {
                      final service = controller.services[index];
                      return ServiceCard(
                        service: service,
                        onTap: () => _showServiceDetails(context, service),
                      );
                    },
                  ),
                const SizedBox(height: AppConstants.spaceXl),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showServiceDetails(BuildContext context, VillageService service) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(service.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(service.description),
            const SizedBox(height: AppConstants.spaceMd),
            Text('Contact: ${service.contactName}'),
            const SizedBox(height: 4),
            Text('Phone: ${service.phoneNumber}'),
            const SizedBox(height: 4),
            Text('Location: ${service.location}'),
            const SizedBox(height: 4),
            Text('Hours: ${service.hours}'),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: service.phoneNumber));
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Copied ${service.phoneNumber}')),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copy Number'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _EmergencyBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.danger.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.danger.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.emergency_rounded, color: AppColors.danger),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '24x7 Emergency Helplines',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.danger,
                      ),
                ),
                Text(
                  'Ambulance: 108  •  Police: 112  •  Fire: 101',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
