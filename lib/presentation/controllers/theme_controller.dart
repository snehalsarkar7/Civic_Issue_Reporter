import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/preferences/preferences_service.dart';
import 'providers.dart';

/// StateNotifier to manage and toggle application theme mode.
class ThemeController extends StateNotifier<ThemeMode> {
  final PreferencesService _preferencesService;

  ThemeController(this._preferencesService)
      : super(_preferencesService.getThemeMode());

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _preferencesService.setThemeMode(mode);
  }
}

final themeControllerProvider =
    StateNotifierProvider<ThemeController, ThemeMode>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return ThemeController(prefs);
});
