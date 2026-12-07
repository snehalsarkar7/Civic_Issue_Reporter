import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/firebase/firebase_bootstrap.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/providers.dart';
import '../../controllers/reports_controller.dart';
import '../../controllers/stats_provider.dart';
import '../../controllers/theme_controller.dart';
import '../../widgets/stat_card.dart';
import '../auth/login_screen.dart';

/// Citizen Profile and Settings Screen with storage manager and demo tools.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  int _storageBytes = 0;
  bool _isLoadingStorage = true;

  @override
  void initState() {
    super.initState();
    _loadStorageInfo();
  }

  Future<void> _loadStorageInfo() async {
    final storageService = ref.read(storageServiceProvider);
    final bytes = await storageService.getTotalStorageBytes();
    if (mounted) {
      setState(() {
        _storageBytes = bytes;
        _isLoadingStorage = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(civicStatsProvider);
    final authState = ref.watch(authControllerProvider);
    final user = authState.user;
    final themeMode = ref.watch(themeControllerProvider);
    final themeNotifier = ref.read(themeControllerProvider.notifier);
    final reportsController = ref.read(reportsControllerProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isFirebaseReady = FirebaseBootstrap.isInitialized;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Citizen Profile & Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Citizen Avatar Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primaryDark,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: (user?.photoUrl != null && user!.photoUrl!.isNotEmpty)
                        ? Image.network(
                            user.photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.person_rounded,
                              size: 36,
                              color: AppColors.primary,
                            ),
                          )
                        : const Icon(
                            Icons.person_rounded,
                            size: 36,
                            color: AppColors.primary,
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                user?.displayName ?? 'Citizen User',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.verified_rounded, size: 16, color: Colors.amberAccent),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          (user?.email.isNotEmpty ?? false)
                              ? user!.email
                              : 'Local Resident & Verified Reporter',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Colors.white70,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                isFirebaseReady && !(user?.isDemo ?? true)
                                    ? 'Google Firebase Connected'
                                    : (user?.isDemo ?? false)
                                        ? 'Demo Google Profile'
                                        : 'Offline Device Profile',
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Spacer(),
                            TextButton.icon(
                              onPressed: () async {
                                await ref.read(authControllerProvider.notifier).signOut();
                                if (context.mounted) {
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                                    (route) => false,
                                  );
                                }
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                backgroundColor: Colors.white.withValues(alpha: 0.16),
                              ),
                              icon: Icon(
                                user != null ? Icons.logout_rounded : Icons.login_rounded,
                                size: 14,
                              ),
                              label: Text(
                                user != null ? 'Sign Out' : 'Sign In',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Statistics Overview
            Text(
              'Your Civic Impact',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Submitted',
                    value: '${stats.total}',
                    icon: Icons.send_rounded,
                    accentColor: AppColors.primaryLight,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: 'Resolved',
                    value: '${stats.resolved}',
                    icon: Icons.check_circle_rounded,
                    accentColor: AppColors.success,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // App Appearance Settings
            Text(
              'Appearance',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: isDark ? theme.colorScheme.surface : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.6)),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.settings_suggest_outlined),
                    title: const Text('System Default'),
                    trailing: themeMode == ThemeMode.system
                        ? const Icon(Icons.check_circle_rounded, color: AppColors.primaryLight)
                        : const Icon(Icons.circle_outlined, color: Colors.grey),
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.system),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.light_mode_outlined),
                    title: const Text('Light Mode'),
                    trailing: themeMode == ThemeMode.light
                        ? const Icon(Icons.check_circle_rounded, color: AppColors.primaryLight)
                        : const Icon(Icons.circle_outlined, color: Colors.grey),
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.light),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.dark_mode_outlined),
                    title: const Text('Dark Mode'),
                    trailing: themeMode == ThemeMode.dark
                        ? const Icon(Icons.check_circle_rounded, color: AppColors.primaryLight)
                        : const Icon(Icons.circle_outlined, color: Colors.grey),
                    onTap: () => themeNotifier.setThemeMode(ThemeMode.dark),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Storage & Offline Data Section
            Text(
              'Storage & Offline Data',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? theme.colorScheme.surface : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.6)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.sd_storage_outlined, color: AppColors.secondary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Local Photos Storage',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _isLoadingStorage
                                  ? 'Calculating size...'
                                  : 'Stored offline: ${( _storageBytes / (1024 * 1024) ).toStringAsFixed(2)} MB',
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.refresh, size: 18),
                        onPressed: _loadStorageInfo,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Developer & Demo Mode Tools
            Text(
              'Developer & Demo Tools',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: isDark ? theme.colorScheme.surface : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.6)),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.playlist_add_rounded, color: AppColors.primaryLight),
                    title: const Text('Seed Sample Civic Reports'),
                    subtitle: const Text('Populates realistic potholes, streetlights & water leaks'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () async {
                      await reportsController.seedSampleReports();
                      await _loadStorageInfo();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sample civic reports added successfully!'),
                            backgroundColor: AppColors.success,
                          ),
                        );
                      }
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.delete_sweep_rounded, color: AppColors.error),
                    title: const Text(
                      'Clear All Local Data',
                      style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text('Deletes all local reports and captured images'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _confirmResetAll(context, reportsController),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // About & Help Information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Civic Issue Reporter v1.0.0',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Built with Flutter & Clean Architecture. Ready for seamless Firebase / REST API cloud backend integration without UI modifications.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onPrimaryContainer,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _confirmResetAll(BuildContext context, ReportsController controller) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All Local Data?'),
        content: const Text(
          'This will permanently erase all local civic reports and all stored image evidence from this device. Are you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await controller.clearAllReports();
              await _loadStorageInfo();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('All local data cleared.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Clear Everything'),
          ),
        ],
      ),
    );
  }
}
