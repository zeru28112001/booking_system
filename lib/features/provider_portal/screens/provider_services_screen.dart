import 'package:flutter/material.dart';
import 'package:booking_system/core/localization/app_language_provider.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_language_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../../core/widgets/app_loading_indicator.dart';
import '../providers/provider_portal_provider.dart';
import '../widgets/service_form_sheet.dart';
import 'provider_service_groups_screen.dart';

class ProviderServicesScreen extends StatelessWidget {
  const ProviderServicesScreen({super.key});

  void _openSheet(BuildContext context, [dynamic service]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => ServiceFormSheet(service: service),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final langProvider = context.watch<AppLanguageProvider>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(langProvider.translate('provider_services_title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.category_outlined),
            tooltip: langProvider.translate('service_groups'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProviderServiceGroupsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded),
            tooltip: langProvider.translate('add_service'),
            onPressed: () => _openSheet(context),
          ),
        ],
      ),
      body: Consumer<ProviderPortalProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.services.isEmpty) {
            return const AppLoadingIndicator();
          }

          final services = provider.services;

          if (services.isEmpty) {
            return AppEmptyState(
              icon: Icons.design_services_outlined,
              title: context.read<AppLanguageProvider>().translateText('No services added'),
              subtitle: context.read<AppLanguageProvider>().translateText('Add your shop services and variants to start accepting bookings.'),
              actionLabel: langProvider.translate('add_service'),
              onAction: () => _openSheet(context),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            itemCount: services.length,
            separatorBuilder: (ctx, i) => const SizedBox(height: AppConstants.spaceSm),
            itemBuilder: (context, index) {
              final s = services[index];
              return Container(
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withAlpha(20),
                        borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                      ),
                      child: const Icon(Icons.content_cut_rounded, color: AppTheme.primary),
                    ),
                    const SizedBox(width: AppConstants.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${AppFormatters.currency(s.price)} · ${s.durationMinutes} mins',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (s.group.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              'Category: ${s.group}',
                              style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined, color: AppTheme.primary),
                      onPressed: () => _openSheet(context, s),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.error),
                      onPressed: () {
                        provider.deleteService(s.id);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => _openSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(langProvider.translate('add_service')),
      ),
    );
  }
}
