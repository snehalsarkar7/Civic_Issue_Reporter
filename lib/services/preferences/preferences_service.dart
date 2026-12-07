import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages local user preferences such as Theme mode, notification flags, etc.
class PreferencesService {
  static const String _keyThemeMode = 'app_theme_mode';
  static const String _keyLocationAssistance = 'location_assistance_enabled';
  static const String _keyNotifications = 'local_notifications_enabled';
  static const String _keyDemoUser = 'demo_google_user_json';

  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  static Future<PreferencesService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return PreferencesService(prefs);
  }

  /// Theme Mode getter (defaults to ThemeMode.system)
  ThemeMode getThemeMode() {
    final index = _prefs.getInt(_keyThemeMode);
    if (index != null && index >= 0 && index < ThemeMode.values.length) {
      return ThemeMode.values[index];
    }
    return ThemeMode.system;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setInt(_keyThemeMode, mode.index);
  }

  /// Location Assistance getter
  bool isLocationAssistanceEnabled() {
    return _prefs.getBool(_keyLocationAssistance) ?? true;
  }

  Future<void> setLocationAssistanceEnabled(bool enabled) async {
    await _prefs.setBool(_keyLocationAssistance, enabled);
  }

  /// Local Notifications getter
  bool areNotificationsEnabled() {
    return _prefs.getBool(_keyNotifications) ?? true;
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(_keyNotifications, enabled);
  }

  String? getDemoUserJson() => _prefs.getString(_keyDemoUser);

  Future<void> setDemoUserJson(String? json) async {
    if (json == null) {
      await _prefs.remove(_keyDemoUser);
    } else {
      await _prefs.setString(_keyDemoUser, json);
    }
  }
}
