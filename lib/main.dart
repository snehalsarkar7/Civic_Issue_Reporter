import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/seed/seed_data_service.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/hybrid_report_repository.dart';
import 'data/repositories/local_report_repository.dart';
import 'presentation/controllers/providers.dart';
import 'presentation/controllers/theme_controller.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'services/firebase/firebase_bootstrap.dart';
import 'services/preferences/preferences_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase safely (runs in demo/offline fallback until configured)
  await FirebaseBootstrap.initialize();

  // Initialize Local Hive Report Database, Cloud Firestore Bridge & SharedPreferences
  final localRepository = await LocalReportRepository.init();
  final repository = HybridReportRepository(local: localRepository);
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
