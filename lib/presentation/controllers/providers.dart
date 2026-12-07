import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/seed/seed_data_service.dart';
import '../../domain/repositories/report_repository.dart';
import '../../services/auth/auth_service.dart';
import '../../services/camera/camera_service.dart';
import '../../services/location/location_service.dart';
import '../../services/preferences/preferences_service.dart';
import '../../services/storage/storage_service.dart';

// Services Providers
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

final cameraServiceProvider = Provider<CameraService>((ref) {
  return CameraService();
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

// Preferences Provider (Overridden in main.dart after init)
final preferencesServiceProvider = Provider<PreferencesService>((ref) {
  throw UnimplementedError('preferencesServiceProvider not initialized');
});

// Auth Service Provider
final authServiceProvider = Provider<AuthService>((ref) {
  final preferences = ref.watch(preferencesServiceProvider);
  return AuthService(preferences);
});

// Repository Provider (Overridden in main.dart after Hive init)
final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  throw UnimplementedError('reportRepositoryProvider not initialized');
});

// Seed Data Service Provider
final seedDataServiceProvider = Provider<SeedDataService>((ref) {
  final repository = ref.watch(reportRepositoryProvider);
  return SeedDataService(repository);
});
