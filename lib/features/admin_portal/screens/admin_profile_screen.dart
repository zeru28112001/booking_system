import 'package:flutter/material.dart';
import 'package:booking_system/core/localization/app_language_provider.dart';
import 'package:booking_system/core/widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:booking_system/features/auth/providers/auth_provider.dart';
import '../providers/admin_portal_provider.dart';
import 'admin_banners_screen.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  void _showChangePasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const LocalizedText('Admin Password & Security'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocalizedText('Super Admin security policy is active.'),
            SizedBox(height: 8),
            LocalizedText('To update security tokens or administrative credentials, contact your platform infrastructure team.',
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const LocalizedText('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final adminProvider = context.watch<AdminPortalProvider>();
    final metrics = adminProvider.metrics;

    return Scaffold(
      appBar: AppBar(
        title: const LocalizedText('Admin Account & Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Admin Profile Card
            Container(
              padding: const EdgeInsets.all(AppConstants.spaceMd),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                border: Border.all(color: AppTheme.divider),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppTheme.primary.withAlpha(30),
                    child: const Icon(Icons.admin_panel_settings_rounded, size: 40, color: AppTheme.primary),
                  ),
                  const SizedBox(width: AppConstants.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LocalizedText('System Administrator',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withAlpha(25),
                            borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                          ),
                          child: const LocalizedText('SUPER ADMIN',
                            style: TextStyle(color: AppTheme.primary, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(height: 6),
                        LocalizedText('admin@booklocal.com · 09 000 000 000',
                          style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spaceLg),

            // Platform Governance & Metrics
            LocalizedText('Platform Infrastructure', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppConstants.spaceSm),
            Container(
              padding: const EdgeInsets.all(AppConstants.spaceMd),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                border: Border.all(color: AppTheme.divider),
              ),
              child: Column(
                children: [
                  _buildInfoRow(context, label: context.read<AppLanguageProvider>().translateText('App Version'), value: 'v1.0.0+1 (Clean Architecture)'),
                  const Divider(height: 20),
                  _buildInfoRow(context, label: context.read<AppLanguageProvider>().translateText('Backend API Status'), value: 'Mock Engine (Active)'),
                  const Divider(height: 20),
                  _buildInfoRow(context, label: context.read<AppLanguageProvider>().translateText('Total Registered Providers'), value: '${metrics['total_providers'] ?? 0} Shops'),
                  const Divider(height: 20),
                  _buildInfoRow(context, label: context.read<AppLanguageProvider>().translateText('Pending Verification Queue'), value: '${metrics['pending_verifications'] ?? 0} Pending'),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spaceLg),

            // Security & Controls
            LocalizedText('Security & System Controls', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppConstants.spaceSm),
            _buildSettingTile(
              context,
              icon: Icons.view_carousel_rounded,
              title: context.read<AppLanguageProvider>().translateText('Promo Banners Management'),
              subtitle: context.read<AppLanguageProvider>().translateText('Create, edit, toggle, or delete home screen promo offers'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminBannersScreen()),
                );
              },
            ),
            _buildSettingTile(
              context,
              icon: Icons.shield_outlined,
              title: context.read<AppLanguageProvider>().translateText('Verification Policy Settings'),
              subtitle: context.read<AppLanguageProvider>().translateText('FR-16 automated document checks and approval rules'),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: LocalizedText('Verification rules are operating on standard policy.')),
                );
              },
            ),
            _buildSettingTile(
              context,
              icon: Icons.lock_outline_rounded,
              title: context.read<AppLanguageProvider>().translateText('Security Credentials'),
              subtitle: context.read<AppLanguageProvider>().translateText('Manage admin authentication keys and passwords'),
              onTap: () => _showChangePasswordDialog(context),
            ),
            const SizedBox(height: AppConstants.spaceLg),

            // Logout Action
            LocalizedText('Account Session', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppConstants.spaceSm),
            Material(
              color: AppTheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                side: const BorderSide(color: AppTheme.divider),
              ),
              child: ListTile(
                leading: const Icon(Icons.logout_rounded, color: AppTheme.error),
                title: const LocalizedText('Logout Admin Portal', style: TextStyle(color: AppTheme.error, fontWeight: FontWeight.bold)),
                onTap: () async {
                  final auth = context.read<AuthProvider>();
                  final router = GoRouter.of(context);
                  await auth.logout();
                  router.go('/login');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, {required String label, required String value}) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSettingTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
      child: Material(
        color: AppTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          side: const BorderSide(color: AppTheme.divider),
        ),
        child: ListTile(
          leading: Icon(icon, color: AppTheme.primary),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: onTap,
        ),
      ),
    );
  }
}
