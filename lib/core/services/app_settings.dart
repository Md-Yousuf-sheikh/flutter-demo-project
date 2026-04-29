import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../helpers/local_storage.dart';
import 'navigation_service.dart';

final appSettings = AppSettings.instance;

class AppSettings {
  AppSettings._();
  static final AppSettings _instance = AppSettings._();
  static AppSettings get instance => _instance;

  // Default values for settings.
  static const Locale _defaultLocale = Locale('ar', 'SA');
  static const ThemeMode _defaultThemeMode = ThemeMode.light;

  // Notifiers for reactive updates.
  late final ValueNotifier<ThemeMode> _themeModeNotifier;
  late final ValueNotifier<Locale> _localeNotifier;

  // Tracks initialization state.
  bool _isInitialized = false;

  /// Initializes app settings.
  ///
  /// Should be called once during app startup after [localStorage.init()].
  void initialize() {
    if (_isInitialized) return;
    _themeModeNotifier = ValueNotifier<ThemeMode>(_loadSavedThemeMode());
    _localeNotifier = ValueNotifier<Locale>(_loadSavedLocale());
    _isInitialized = true;
  }

  // -------------------- Theme Mode Management --------------------

  /// Notifier for theme mode changes.
  ///
  /// Listen to this for reactive UI updates.
  ValueNotifier<ThemeMode> get themeModeNotifier {
    _ensureInitialized();
    return _themeModeNotifier;
  }

  /// Returns the current theme mode.
  ThemeMode get themeMode {
    _ensureInitialized();
    return _themeModeNotifier.value;
  }

  /// Updates the theme mode and persists it to storage.
  set themeMode(ThemeMode mode) {
    _ensureInitialized();
    if (_themeModeNotifier.value == mode) return;
    _themeModeNotifier.value = mode;
    _saveThemeMode(mode);
  }

  /// Returns `true` if the current effective theme is dark.
  ///
  /// Takes into account system theme when [ThemeMode.system] is selected.
  bool get isDarkMode {
    _ensureInitialized();
    return switch (themeMode) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => _isSystemDarkMode,
    };
  }

  /// Checks if the system theme is dark using [MediaQuery].
  bool get _isSystemDarkMode {
    try {
      final context = navigator.context;
      return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    } catch (e) {
      // Fallback if context is not available.
      return false;
    }
  }

  // -------------------- Locale Management --------------------

  /// Notifier for locale changes.
  ///
  /// Listen to this for reactive UI updates.
  ValueNotifier<Locale> get localeNotifier {
    _ensureInitialized();
    return _localeNotifier;
  }

  /// Returns the current locale.
  Locale get locale {
    _ensureInitialized();
    return _localeNotifier.value;
  }

  /// Updates the locale and applies it to EasyLocalization.
  set locale(Locale? newLocale) {
    _ensureInitialized();
    final targetLocale = newLocale ?? _defaultLocale;
    if (_localeNotifier.value == targetLocale) return;
    _localeNotifier.value = targetLocale;
    _saveLocale(targetLocale);
  }

  // -------------------- Private Helper Methods --------------------

  /// Ensures that [AppSettings] has been initialized.
  void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError(
        'AppSettings must be initialized before use. '
        'Call appSettings.initialize() during app startup.',
      );
    }
  }

  /// Loads the saved theme mode from storage, or returns the default.
  ThemeMode _loadSavedThemeMode() {
    try {
      final savedIndex = localStorage.find<int>(localStorage.themeModeKey);
      if (savedIndex != null &&
          savedIndex >= 0 &&
          savedIndex < ThemeMode.values.length) {
        return ThemeMode.values[savedIndex];
      }
    } catch (e) {
      debugPrint('Error loading theme mode: $e');
    }
    return _defaultThemeMode;
  }

  /// Loads the saved locale from storage, or returns the default.
  Locale _loadSavedLocale() {
    try {
      final savedLocale = localStorage
          .find<String>(localStorage.localeKey)
          ?.split('-');
      return savedLocale != null && savedLocale.isNotEmpty
          ? Locale(savedLocale.first, savedLocale.lastOrNull)
          : _defaultLocale;
    } catch (e) {
      debugPrint('Error loading locale: $e');
      return _defaultLocale;
    }
  }

  /// Persists the theme mode to storage.
  Future<void> _saveThemeMode(ThemeMode mode) async {
    try {
      await localStorage.save(localStorage.themeModeKey, mode.index);
    } catch (e) {
      debugPrint('Error saving theme mode: $e');
    }
  }

  /// Persists the locale to storage and applies it to EasyLocalization.
  Future<void> _saveLocale(Locale locale) async {
    try {
      final context = navigator.context;
      EasyLocalization.of(context)?.setLocale(locale);
      await localStorage.save(localStorage.localeKey, locale.toLanguageTag());
    } catch (e) {
      debugPrint('Error applying locale: $e');
    }
  }

  /// Resets all settings to their default values.
  Future<void> reset() async {
    _ensureInitialized();
    themeMode = _defaultThemeMode;
    locale = _defaultLocale;
  }

  /// Disposes all notifiers and marks as uninitialized.
  void dispose() {
    if (_isInitialized) {
      _themeModeNotifier.dispose();
      _localeNotifier.dispose();
      _isInitialized = false;
    }
  }
}
