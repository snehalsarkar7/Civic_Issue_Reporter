import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/seed/seed_data_service.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/local_report_repository.dart';
import 'presentation/controllers/providers.dart';
import 'presentation/controllers/theme_controller.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'services/preferences/preferences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Local Hive Report Database & SharedPreferences
  final repository = await LocalReportRepository.init();
  final preferences = await PreferencesService.init();

  // Populate realistic sample civic reports if the local database is fresh
  final seedService = SeedDataService(repository);
  await seedService.seedIfEmpty();

  runApp(
    ProviderScope(
      overrides: [
        reportRepositoryProvider.overrideWithValue(repository),
        preferencesServiceProvider.overrideWithValue(preferences),
      ],
      child: const CivicApp(),
    ),
  );
}

/// Root Application Widget for Civic Issue Reporter.
class CivicApp extends ConsumerWidget {
  const CivicApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeControllerProvider);

    return MaterialApp(
      title: 'Civic Issue Reporter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const SplashScreen(),
    );
  }
}
