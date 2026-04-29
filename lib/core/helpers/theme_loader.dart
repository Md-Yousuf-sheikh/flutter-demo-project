import 'dart:convert';
import 'dart:developer' show log;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/colour.dart';

/// Service responsible for loading and parsing theme configuration from JSON.
///
/// Provides centralized theme management with caching and fallback support.
class ThemeLoader {
  ThemeLoader._();

  static Map<String, dynamic>? _themeData;
  static final Map<ThemeMode, ColorPalette> _paletteCache = {};

  /// Loads theme configuration from assets.
  ///
  /// Should be called once during app initialization.
  /// Throws [Exception] if loading fails critically.
  static Future<void> loadTheme() async {
    try {
      final jsonString = await rootBundle.loadString('assets/files/theme.json');
      _themeData = json.decode(jsonString) as Map<String, dynamic>;
      _paletteCache.clear(); // Clear cache when theme reloads
    } catch (e) {
      log('⚠️ Failed to load theme.json: $e');
      _themeData = null;
      rethrow;
    }
  }

  /// Retrieves the color palette for the specified theme mode.
  ///
  /// Returns cached palette if available, otherwise generates and caches.
  /// Falls back to default palette if JSON data is unavailable.
  static ColorPalette getColorPalette(ThemeMode mode) {
    // Return cached palette if exists
    if (_paletteCache.containsKey(mode)) {
      return _paletteCache[mode]!;
    }

    // Fallback to default if JSON not loaded
    if (_themeData == null) {
      final defaultPalette = mode == ThemeMode.light
          ? ColorPalette.light()
          : ColorPalette.dark();
      _paletteCache[mode] = defaultPalette;
      return defaultPalette;
    }

    final palette = _buildColorPalette(mode);
    _paletteCache[mode] = palette;
    return palette;
  }

  /// Builds a color palette from JSON data for the specified mode.
  static ColorPalette _buildColorPalette(ThemeMode mode) {
    final themeKey = mode == ThemeMode.light ? 'light' : 'dark';
    final themeData = _themeData!['themes'][themeKey] as Map<String, dynamic>;
    final colors = themeData['colors'] as Map<String, dynamic>;
    final components = themeData['components'] as Map<String, dynamic>?;

    return ColorPalette(
      // Primary colors
      primary: _parseColor(colors, ['primary', 'main']) ?? Colors.transparent,
      inversePrimary:
          _parseColor(colors, ['primary', 'inverse']) ?? Colors.transparent,
      onPrimary:
          _parseColor(colors, ['primary', 'onPrimary']) ?? Colors.transparent,
      primaryContainer:
          _parseColor(colors, ['primary', 'container']) ?? Colors.transparent,
      primaryLight:
          _parseColor(colors, ['primary', 'light']) ?? Colors.transparent,
      primaryDark:
          _parseColor(colors, ['primary', 'dark']) ?? Colors.transparent,
      primaryFixed: _parseColorOptional(colors, ['primary', 'primaryFixed']),
      primaryFixedDim: _parseColorOptional(colors, [
        'primary',
        'primaryFixedDim',
      ]),

      // Secondary colors
      secondary:
          _parseColor(colors, ['secondary', 'main']) ?? Colors.transparent,
      onSecondary:
          _parseColor(colors, ['secondary', 'onSecondary']) ??
          Colors.transparent,
      secondaryContainer:
          _parseColor(colors, ['secondary', 'container']) ?? Colors.transparent,
      secondaryFixed: _parseColorOptional(colors, [
        'secondary',
        'secondaryFixed',
      ]),
      secondaryFixedDim: _parseColorOptional(colors, [
        'secondary',
        'secondaryFixedDim',
      ]),

      // Tertiary colors
      tertiary: _parseColor(colors, ['tertiary', 'main']) ?? Colors.transparent,
      onTertiary:
          _parseColor(colors, ['tertiary', 'onTertiary']) ?? Colors.transparent,
      tertiaryContainer:
          _parseColor(colors, ['tertiary', 'container']) ?? Colors.transparent,
      tertiaryFixed: _parseColorOptional(colors, ['tertiary', 'tertiaryFixed']),
      tertiaryFixedDim: _parseColorOptional(colors, [
        'tertiary',
        'tertiaryFixedDim',
      ]),

      // Surface colors
      surface: _parseColor(colors, ['surface', 'main']) ?? Colors.transparent,
      inverseSurface:
          _parseColor(colors, ['surface', 'inverse']) ?? Colors.transparent,
      onSurface:
          _parseColor(colors, ['surface', 'onSurface']) ?? Colors.transparent,
      scaffold:
          _parseColor(colors, ['surface', 'scaffold']) ?? Colors.transparent,
      card: _parseColor(colors, ['surface', 'card']) ?? Colors.transparent,
      highlight:
          _parseColor(colors, ['surface', 'highlight']) ?? Colors.transparent,

      // Text colors
      icon: _parseColor(colors, ['text', 'icon']) ?? Colors.transparent,
      headline: _parseColor(colors, ['text', 'headline']) ?? Colors.transparent,
      paragraph:
          _parseColor(colors, ['text', 'paragraph']) ?? Colors.transparent,
      subtitle: _parseColor(colors, ['text', 'subtitle']) ?? Colors.transparent,
      hint: _parseColor(colors, ['text', 'hint']) ?? Colors.transparent,
      // Border colors
      outline:
          _parseColor(colors, ['borders', 'outline']) ?? Colors.transparent,
      outlineVariant:
          _parseColor(colors, ['borders', 'outlineVariant']) ??
          Colors.transparent,
      divider:
          _parseColor(colors, ['borders', 'divider']) ?? Colors.transparent,

      // State colors
      disable: _parseColor(colors, ['state', 'disabled']) ?? Colors.transparent,
      error: _parseColor(colors, ['state', 'error']) ?? Colors.transparent,
      onError: _parseColor(colors, ['state', 'onError']) ?? Colors.transparent,
      warning: _parseColor(colors, ['state', 'warning']) ?? Colors.transparent,
      success: _parseColor(colors, ['state', 'success']) ?? Colors.transparent,
      info: _parseColor(colors, ['state', 'info']) ?? Colors.transparent,

      // Special colors
      shadow: _parseColor(colors, ['special', 'shadow']) ?? Colors.transparent,
      rating: _parseColor(colors, ['special', 'rating']) ?? Colors.transparent,
      premium:
          _parseColor(colors, ['special', 'premium']) ?? Colors.transparent,
      badge: _parseColor(colors, ['special', 'badge']) ?? Colors.transparent,

      // Component colors - AppBar
      appBarBackground: _parseComponentColor(components, [
        'appBar',
        'backgroundColor',
      ]),
      appBarForeground: _parseComponentColor(components, [
        'appBar',
        'foregroundColor',
      ]),
      appBarBorder: _parseComponentColor(components, ['appBar', 'borderColor']),
      appBarShadow: _parseComponentColor(components, ['appBar', 'shadowColor']),

      // Drawer
      drawerBackground: _parseComponentColor(components, [
        'drawer',
        'backgroundColor',
      ]),
      drawerScrim: _parseComponentColor(components, ['drawer', 'scrimColor']),
      drawerShadow: _parseComponentColor(components, ['drawer', 'shadowColor']),

      // Bottom Navigation
      bottomNavBackground: _parseComponentColor(components, [
        'bottomNavigation',
        'backgroundColor',
      ]),
      bottomNavSelected: _parseComponentColor(components, [
        'bottomNavigation',
        'selectedColor',
      ]),
      bottomNavUnselected: _parseComponentColor(components, [
        'bottomNavigation',
        'unselectedColor',
      ]),

      // Card
      cardBackground: _parseComponentColor(components, [
        'card',
        'backgroundColor',
      ]),
      cardBorder: _parseComponentColor(components, ['card', 'borderColor']),
      cardShadow: _parseComponentColor(components, ['card', 'shadowColor']),

      // Bottom Sheet
      bottomSheetBackground: _parseComponentColor(components, [
        'bottomSheet',
        'backgroundColor',
      ]),
      bottomSheetShadow: _parseComponentColor(components, [
        'bottomSheet',
        'shadowColor',
      ]),

      // Button - Primary
      buttonPrimary: _parseComponentColor(components, [
        'button',
        'primary',
        'main',
      ]),
      buttonPrimaryFixed: _parseComponentColor(components, [
        'button',
        'primary',
        'primaryFixed',
      ]),
      buttonPrimaryFixedDim: _parseComponentColor(components, [
        'button',
        'primary',
        'primaryFixedDim',
      ]),
      buttonOnPrimary: _parseComponentColor(components, [
        'button',
        'primary',
        'onPrimary',
      ]),

      // Button - Secondary
      buttonSecondary: _parseComponentColor(components, [
        'button',
        'secondary',
        'main',
      ]),
      buttonSecondaryFixed: _parseComponentColor(components, [
        'button',
        'secondary',
        'secondaryFixed',
      ]),
      buttonSecondaryFixedDim: _parseComponentColor(components, [
        'button',
        'secondary',
        'secondaryFixedDim',
      ]),
      buttonOnSecondary: _parseComponentColor(components, [
        'button',
        'secondary',
        'onSecondary',
      ]),

      // Button - Tertiary
      buttonTertiary: _parseComponentColor(components, [
        'button',
        'tertiary',
        'main',
      ]),
      buttonTertiaryFixed: _parseComponentColor(components, [
        'button',
        'tertiary',
        'tertiaryFixed',
      ]),
      buttonTertiaryFixedDim: _parseComponentColor(components, [
        'button',
        'tertiary',
        'tertiaryFixedDim',
      ]),
      buttonOnTertiary: _parseComponentColor(components, [
        'button',
        'tertiary',
        'onTertiary',
      ]),

      // Button - Danger
      buttonDanger: _parseComponentColor(components, [
        'button',
        'danger',
        'error',
      ]),
      buttonOnDanger: _parseComponentColor(components, [
        'button',
        'danger',
        'onError',
      ]),

      // Button - Disable
      buttonDisable: _parseComponentColor(components, [
        'button',
        'disable',
        'surface',
      ]),
      buttonOnDisable: _parseComponentColor(components, [
        'button',
        'disable',
        'onSurface',
      ]),

      // Button - Shadow & Border
      buttonShadow: _parseComponentColor(components, ['button', 'shadowColor']),
      buttonBorder: _parseComponentColor(components, ['button', 'borderColor']),

      // Input
      inputBackground: _parseComponentColor(components, [
        'input',
        'backgroundColor',
      ]),
      inputBorder: _parseComponentColor(components, ['input', 'borderColor']),
      inputFocusedBorder: _parseComponentColor(components, [
        'input',
        'focusedBorderColor',
      ]),
      inputErrorBorder: _parseComponentColor(components, [
        'input',
        'errorBorderColor',
      ]),
      inputLabel: _parseComponentColor(components, ['input', 'labelColor']),
      inputHint: _parseComponentColor(components, ['input', 'hintColor']),
      inputText: _parseComponentColor(components, ['input', 'textColor']),
      inputErrorText: _parseComponentColor(components, [
        'input',
        'errorTextColor',
      ]),

      // Dropdown Menu
      dropdownMenuBackground: _parseComponentColor(components, [
        'dropdownMenu',
        'backgroundColor',
      ]),
      dropdownMenuShadow: _parseComponentColor(components, [
        'dropdownMenu',
        'shadowColor',
      ]),
      dropdownMenuText: _parseComponentColor(components, [
        'dropdownMenu',
        'textColor',
      ]),
      dropdownMenuSelectedText: _parseComponentColor(components, [
        'dropdownMenu',
        'selectedTextColor',
      ]),

      // Chip
      chipBackground: _parseComponentColor(components, [
        'chip',
        'backgroundColor',
      ]),
      chipSelectedBackground: _parseComponentColor(components, [
        'chip',
        'selectedBackgroundColor',
      ]),
      chipText: _parseComponentColor(components, ['chip', 'textColor']),
      chipSelectedText: _parseComponentColor(components, [
        'chip',
        'selectedTextColor',
      ]),
      chipShadow: _parseComponentColor(components, ['chip', 'shadowColor']),
      chipBorder: _parseComponentColor(components, ['chip', 'borderColor']),

      // Dialog
      dialogBackground: _parseComponentColor(components, [
        'dialog',
        'backgroundColor',
      ]),
      dialogTitle: _parseComponentColor(components, ['dialog', 'titleColor']),
      dialogContent: _parseComponentColor(components, [
        'dialog',
        'contentColor',
      ]),

      // Snackbar
      snackbarBackground: _parseComponentColor(components, [
        'snackbar',
        'backgroundColor',
      ]),
      snackbarText: _parseComponentColor(components, ['snackbar', 'textColor']),
      snackbarAction: _parseComponentColor(components, [
        'snackbar',
        'actionColor',
      ]),

      // ListTile
      listTileBackground: _parseComponentColor(components, [
        'listTile',
        'backgroundColor',
      ]),
      listTileSelectedBackground: _parseComponentColor(components, [
        'listTile',
        'selectedBackgroundColor',
      ]),
      listTileSelected: _parseComponentColor(components, [
        'listTile',
        'selectedColor',
      ]),
      listTileTitle: _parseComponentColor(components, [
        'listTile',
        'titleColor',
      ]),
      listTileSubtitle: _parseComponentColor(components, [
        'listTile',
        'subtitleColor',
      ]),
      listTileIcon: _parseComponentColor(components, ['listTile', 'iconColor']),
      listTileBorder: _parseComponentColor(components, [
        'listTile',
        'borderColor',
      ]),

      // ExpansionTile
      expansionTileBackground: _parseComponentColor(components, [
        'expansionTile',
        'backgroundColor',
      ]),
      expansionTileCollapsedBackground: _parseComponentColor(components, [
        'expansionTile',
        'collapsedBackgroundColor',
      ]),
      expansionTileText: _parseComponentColor(components, [
        'expansionTile',
        'textColor',
      ]),
      expansionTileCollapsedText: _parseComponentColor(components, [
        'expansionTile',
        'collapsedTextColor',
      ]),
      expansionTileIcon: _parseComponentColor(components, [
        'expansionTile',
        'iconColor',
      ]),
      expansionTileCollapsedIcon: _parseComponentColor(components, [
        'expansionTile',
        'collapsedIconColor',
      ]),
      expansionTileBorder: _parseComponentColor(components, [
        'expansionTile',
        'borderColor',
      ]),
      expansionTileCollapsedBorder: _parseComponentColor(components, [
        'expansionTile',
        'collapsedBorderColor',
      ]),

      // Tab
      tabLabel: _parseComponentColor(components, ['tab', 'labelColor']),
      tabUnselectedLabel: _parseComponentColor(components, [
        'tab',
        'unselectedLabelColor',
      ]),
      tabIndicator: _parseComponentColor(components, ['tab', 'indicatorColor']),
      tabDivider: _parseComponentColor(components, ['tab', 'dividerColor']),

      // Switch
      switchActiveTrack: _parseComponentColor(components, [
        'switch',
        'activeTrackColor',
      ]),
      switchInactiveTrack: _parseComponentColor(components, [
        'switch',
        'inactiveTrackColor',
      ]),
      switchActiveThumb: _parseComponentColor(components, [
        'switch',
        'activeThumbColor',
      ]),
      switchInactiveThumb: _parseComponentColor(components, [
        'switch',
        'inactiveThumbColor',
      ]),

      // Checkbox
      checkboxChecked: _parseComponentColor(components, [
        'checkbox',
        'checkedColor',
      ]),
      checkboxUnchecked: _parseComponentColor(components, [
        'checkbox',
        'uncheckedColor',
      ]),
      checkboxCheckmark: _parseComponentColor(components, [
        'checkbox',
        'checkmarkColor',
      ]),

      // Radio
      radioSelected: _parseComponentColor(components, [
        'radio',
        'selectedColor',
      ]),
      radioUnselected: _parseComponentColor(components, [
        'radio',
        'unselectedColor',
      ]),

      // Slider
      sliderActive: _parseComponentColor(components, ['slider', 'activeColor']),
      sliderInactive: _parseComponentColor(components, [
        'slider',
        'inactiveColor',
      ]),
      sliderThumb: _parseComponentColor(components, ['slider', 'thumbColor']),

      // Progress Indicator
      progressIndicator: _parseComponentColor(components, [
        'progressIndicator',
        'color',
      ]),
      progressBackground: _parseComponentColor(components, [
        'progressIndicator',
        'backgroundColor',
      ]),

      // Badge
      badgeBackground: _parseComponentColor(components, [
        'badge',
        'backgroundColor',
      ]),
      badgeText: _parseComponentColor(components, ['badge', 'textColor']),
    );
  }

  /// Retrieves a nested value from a map using a path of keys.
  static dynamic _getNestedValue(Map<String, dynamic> map, List<String> path) {
    dynamic current = map;
    for (final key in path) {
      if (current is! Map<String, dynamic> || !current.containsKey(key)) {
        return null;
      }
      current = current[key];
    }
    return current;
  }

  /// Parses a required color from the colors section.
  static Color? _parseColor(Map<String, dynamic> colors, List<String> path) {
    final colorString = _getNestedValue(colors, path);
    if (colorString == null) {
      log('⚠️ Missing required color at path: ${path.join(".")}');
      return null;
    }
    return _parseColorString(colorString as String);
  }

  /// Parses an optional color from the colors section.
  static Color? _parseColorOptional(
    Map<String, dynamic> colors,
    List<String> path,
  ) {
    final colorString = _getNestedValue(colors, path);
    return colorString != null
        ? _parseColorString(colorString as String)
        : null;
  }

  /// Parses an optional color from the components section.
  static Color? _parseComponentColor(
    Map<String, dynamic>? components,
    List<String> path,
  ) {
    if (components == null) return null;
    final colorString = _getNestedValue(components, path);
    return colorString != null
        ? _parseColorString(colorString as String)
        : null;
  }

  /// Converts a color string to a Color object.
  ///
  /// Supports:
  /// - Hex format: #RGB, #ARGB, #RRGGBB, #AARRGGBB
  /// - RGBA format: rgba(r, g, b, a)
  static Color _parseColorString(String colorString) {
    try {
      // Handle empty string
      if (colorString.trim().isEmpty) return Colors.transparent;

      // Handle rgba format: rgba(255, 255, 255, 0.5)
      if (colorString.startsWith('rgba')) {
        final match = RegExp(
          r'rgba\((\d+),\s*(\d+),\s*(\d+),\s*([\d.]+)\)',
        ).firstMatch(colorString);
        if (match != null) {
          return Color.fromRGBO(
            int.parse(match.group(1)!),
            int.parse(match.group(2)!),
            int.parse(match.group(3)!),
            double.parse(match.group(4)!),
          );
        }
      }

      // Handle hex format: #RGB, #ARGB, #RRGGBB, #AARRGGBB
      String hex = colorString.replaceAll('#', '');

      // Expand shorthand notation
      if (hex.length == 3) {
        hex = hex.split('').map((char) => char * 2).join();
      } else if (hex.length == 4) {
        hex = hex.split('').map((char) => char * 2).join();
      }

      // Add alpha channel if missing
      if (hex.length == 6) {
        hex = 'FF$hex';
      }

      return Color(int.parse(hex, radix: 16));
    } catch (e) {
      log('⚠️ Invalid color format "$colorString": $e');
      return Colors.transparent;
    }
  }

  /// Clears all cached palettes. Useful when hot-reloading themes.
  static void clearCache() {
    _paletteCache.clear();
  }
}
