import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';
import '../core/di/injection_container.dart';

/// Theme state notifier
class ThemeNotifier extends StateNotifier<ThemeMode> {
  final Ref ref;

  ThemeNotifier(this.ref) : super(ThemeMode.system) {
    _loadTheme();
  }

  /// Load theme from storage
  Future<void> _loadTheme() async {
    try {
      final storageService = ref.read(storageServiceProvider);
      final themeString = await storageService.getString(AppConstants.themeKey);

      if (themeString != null) {
        state = _themeModeFromString(themeString);
      }
    } catch (e) {
      // If error, keep system theme
      state = ThemeMode.system;
    }
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    final newTheme = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await setTheme(newTheme);
  }

  /// Set specific theme mode
  Future<void> setTheme(ThemeMode themeMode) async {
    state = themeMode;

    try {
      final storageService = ref.read(storageServiceProvider);
      await storageService.setString(
        AppConstants.themeKey,
        _themeModeToStringValue(themeMode),
      );
    } catch (e) {
      // Handle error silently
    }
  }

  /// Check if current theme is dark
  bool get isDarkMode => state == ThemeMode.dark;

  /// Check if current theme is light
  bool get isLightMode => state == ThemeMode.light;

  /// Check if current theme is system
  bool get isSystemMode => state == ThemeMode.system;

  /// Convert string to ThemeMode
  ThemeMode _themeModeFromString(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Convert ThemeMode to string
  String _themeModeToStringValue(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

/// Theme provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier(ref);
});
