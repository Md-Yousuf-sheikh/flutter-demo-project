import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../services/app_settings.dart';

class ColorPalette {
  // Core colors
  Color primary;
  Color inversePrimary;
  Color onPrimary;
  Color primaryContainer;
  Color primaryLight;
  Color primaryDark;
  Color? primaryFixed;
  Color? primaryFixedDim;
  Color secondary;
  Color onSecondary;
  Color secondaryContainer;
  Color? secondaryFixed;
  Color? secondaryFixedDim;
  Color tertiary;
  Color onTertiary;
  Color tertiaryContainer;
  Color? tertiaryFixed;
  Color? tertiaryFixedDim;
  Color highlight;
  Color surface;
  Color onSurface;
  Color inverseSurface;
  Color scaffold;
  Color card;
  Color shadow;
  Color icon;
  Color headline;
  Color paragraph;
  Color subtitle;
  Color hint;
  Color outline;
  Color outlineVariant;
  Color divider;
  Color disable;
  Color error;
  Color onError;
  Color warning;
  Color success;
  Color info;
  Color rating;
  Color premium;
  Color badge;

  // Component colors
  Color? appBarBackground;
  Color? appBarForeground;
  Color? appBarBorder;
  Color? appBarShadow;
  Color? drawerBackground;
  Color? drawerScrim;
  Color? drawerShadow;
  Color? bottomNavBackground;
  Color? bottomNavSelected;
  Color? bottomNavUnselected;
  Color? cardBackground;
  Color? cardBorder;
  Color? cardShadow;
  Color? bottomSheetBackground;
  Color? bottomSheetShadow;
  Color? bottomSheetDragHandle;
  Color? buttonPrimary;
  Color? buttonPrimaryFixed;
  Color? buttonPrimaryFixedDim;
  Color? buttonOnPrimary;
  Color? buttonSecondary;
  Color? buttonSecondaryFixed;
  Color? buttonSecondaryFixedDim;
  Color? buttonOnSecondary;
  Color? buttonTertiary;
  Color? buttonTertiaryFixed;
  Color? buttonTertiaryFixedDim;
  Color? buttonOnTertiary;
  Color? buttonDanger;
  Color? buttonOnDanger;
  Color? buttonBorder;
  Color? buttonDisable;
  Color? buttonOnDisable;
  Color? buttonShadow;
  Color? inputBackground;
  Color? inputBorder;
  Color? inputFocusedBorder;
  Color? inputErrorBorder;
  Color? inputLabel;
  Color? inputHint;
  Color? inputText;
  Color? inputErrorText;
  Color? dropdownMenuBackground;
  Color? dropdownMenuShadow;
  Color? dropdownMenuText;
  Color? dropdownMenuSelectedText;
  Color? chipBackground;
  Color? chipSelectedBackground;
  Color? chipText;
  Color? chipSelectedText;
  Color? chipShadow;
  Color? chipBorder;
  Color? chipSelectedBorder;
  Color? dialogBackground;
  Color? dialogTitle;
  Color? dialogContent;
  Color? snackbarBackground;
  Color? snackbarText;
  Color? snackbarAction;
  Color? listTileBackground;
  Color? listTileSelectedBackground;
  Color? listTileSelected;
  Color? listTileTitle;
  Color? listTileSubtitle;
  Color? listTileIcon;
  Color? listTileBorder;
  Color? expansionTileBackground;
  Color? expansionTileCollapsedBackground;
  Color? expansionTileText;
  Color? expansionTileCollapsedText;
  Color? expansionTileIcon;
  Color? expansionTileCollapsedIcon;
  Color? expansionListTileSelectedIcon;
  Color? expansionTileBorder;
  Color? expansionTileCollapsedBorder;
  Color? tabLabel;
  Color? tabUnselectedLabel;
  Color? tabIndicator;
  Color? tabDivider;
  Color? switchActiveTrack;
  Color? switchInactiveTrack;
  Color? switchActiveThumb;
  Color? switchInactiveThumb;
  Color? checkboxChecked;
  Color? checkboxUnchecked;
  Color? checkboxCheckmark;
  Color? radioSelected;
  Color? radioUnselected;
  Color? sliderActive;
  Color? sliderInactive;
  Color? sliderThumb;
  Color? progressIndicator;
  Color? progressBackground;
  Color? badgeBackground;
  Color? badgeText;

  ColorPalette({
    required this.primary,
    required this.inversePrimary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.primaryLight,
    required this.primaryDark,
    this.primaryFixed,
    this.primaryFixedDim,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    this.secondaryFixed,
    this.secondaryFixedDim,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    this.tertiaryFixed,
    this.tertiaryFixedDim,
    required this.highlight,
    required this.surface,
    required this.inverseSurface,
    required this.onSurface,
    required this.scaffold,
    required this.card,
    required this.shadow,
    required this.icon,
    required this.headline,
    required this.paragraph,
    required this.subtitle,
    required this.hint,
    required this.outline,
    required this.outlineVariant,
    required this.divider,
    required this.disable,
    required this.error,
    required this.onError,
    required this.warning,
    required this.success,
    required this.info,
    required this.rating,
    required this.premium,
    required this.badge,
    this.appBarBackground,
    this.appBarForeground,
    this.appBarBorder,
    this.appBarShadow,
    this.drawerBackground,
    this.drawerScrim,
    this.drawerShadow,
    this.bottomNavBackground,
    this.bottomNavSelected,
    this.bottomNavUnselected,
    this.cardBackground,
    this.cardBorder,
    this.cardShadow,
    this.bottomSheetBackground,
    this.bottomSheetShadow,
    this.bottomSheetDragHandle,
    this.buttonPrimary,
    this.buttonPrimaryFixed,
    this.buttonPrimaryFixedDim,
    this.buttonOnPrimary,
    this.buttonSecondary,
    this.buttonSecondaryFixed,
    this.buttonSecondaryFixedDim,
    this.buttonOnSecondary,
    this.buttonTertiary,
    this.buttonTertiaryFixed,
    this.buttonTertiaryFixedDim,
    this.buttonOnTertiary,
    this.buttonDanger,
    this.buttonOnDanger,
    this.buttonBorder,
    this.buttonDisable,
    this.buttonOnDisable,
    this.buttonShadow,
    this.inputBackground,
    this.inputBorder,
    this.inputFocusedBorder,
    this.inputErrorBorder,
    this.inputLabel,
    this.inputHint,
    this.inputText,
    this.inputErrorText,
    this.dropdownMenuBackground,
    this.dropdownMenuShadow,
    this.dropdownMenuText,
    this.dropdownMenuSelectedText,
    this.chipBackground,
    this.chipSelectedBackground,
    this.chipText,
    this.chipSelectedText,
    this.chipShadow,
    this.chipBorder,
    this.chipSelectedBorder,
    this.dialogBackground,
    this.dialogTitle,
    this.dialogContent,
    this.snackbarBackground,
    this.snackbarText,
    this.snackbarAction,
    this.listTileBackground,
    this.listTileSelectedBackground,
    this.listTileSelected,
    this.listTileTitle,
    this.listTileSubtitle,
    this.listTileIcon,
    this.listTileBorder,
    this.expansionTileBackground,
    this.expansionTileCollapsedBackground,
    this.expansionTileText,
    this.expansionTileCollapsedText,
    this.expansionTileIcon,
    this.expansionTileCollapsedIcon,
    this.expansionTileBorder,
    this.expansionTileCollapsedBorder,
    this.tabLabel,
    this.tabUnselectedLabel,
    this.tabIndicator,
    this.tabDivider,
    this.switchActiveTrack,
    this.switchInactiveTrack,
    this.switchActiveThumb,
    this.switchInactiveThumb,
    this.checkboxChecked,
    this.checkboxUnchecked,
    this.checkboxCheckmark,
    this.radioSelected,
    this.radioUnselected,
    this.sliderActive,
    this.sliderInactive,
    this.sliderThumb,
    this.progressIndicator,
    this.progressBackground,
    this.badgeBackground,
    this.badgeText,
  });

  factory ColorPalette.light() => ColorPalette(
    primary: const Color(0xFF9810FA),
    inversePrimary: const Color(0xFFFFFFFF),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFF3E8FF),
    primaryLight: const Color(0xFFAD46FF),
    primaryDark: const Color(0xFFEC003F),
    primaryFixed: const Color(0xFF9810FA),
    primaryFixedDim: const Color(0xFFAD46FF),
    secondary: const Color(0xFF2B7FFF),
    onSecondary: const Color(0xFFFFFFFF),
    secondaryContainer: const Color(0xFFDBEAFE),
    secondaryFixed: const Color(0xFF2B7FFF),
    secondaryFixedDim: const Color(0xFF155DFC),
    tertiary: const Color(0xFFFF637E),
    onTertiary: const Color(0xFFFFFFFF),
    tertiaryContainer: const Color(0xFFFDF2F8),
    tertiaryFixed: const Color(0xFFFF637E),
    tertiaryFixedDim: const Color(0xFFEC003F),
    surface: const Color(0xFFFFFFFF),
    inverseSurface: const Color(0xFFF5F2F8),
    onSurface: const Color(0xFF030213),
    highlight: const Color(0xFFF3F4F6),
    scaffold: const Color(0xFFFFFFFF),
    card: const Color(0xFFFFFFFF),
    shadow: const Color(0x80AD46FF),
    icon: const Color(0xFF0A0A0A),
    headline: const Color(0xFF0A0A0A),
    paragraph: const Color(0xFF364153),
    subtitle: const Color(0xFF4A5565),
    hint: const Color(0xFF717182),
    outline: const Color(0xFFE5E7EB),
    outlineVariant: const Color(0xFFA3A3A3),
    divider: const Color(0xFFE5E7EB),
    disable: const Color(0xFFECEEF2),
    error: const Color(0xFFEC003F),
    onError: const Color(0xFFFFFFFF),
    warning: const Color(0xFFFFDF20),
    success: const Color(0xFF00A63E),
    info: const Color(0xFF155DFC),
    rating: const Color(0xFFF0B100),
    premium: const Color(0xFFFFDF20),
    badge: const Color(0xFFD4183D),
    appBarBackground: const Color(0x99FFFFFF),
    appBarForeground: const Color(0xFF0A0A0A),
    appBarBorder: const Color(0xFFE5E7EB),
    appBarShadow: const Color(0x00000000),
    drawerScrim: const Color(0xFF000000),
    drawerShadow: const Color(0x40FFFFFF),
    bottomNavBackground: const Color(0x99FFFFFF),
    bottomNavSelected: const Color(0xFF9810FA),
    bottomNavUnselected: const Color(0xFF6A7282),
    cardBackground: const Color(0xFFFFFFFF),
    cardBorder: const Color(0xFFE5E7EB),
    cardShadow: const Color(0x80AD46FF),
    bottomSheetBackground: const Color(0xFFFFFFFF),
    bottomSheetShadow: const Color(0x40FFFFFF),
    bottomSheetDragHandle: const Color(0xFFD1D5DC),
    buttonPrimary: const Color(0xFFAD46FF),
    buttonPrimaryFixed: const Color(0xFFAD46FF),
    buttonPrimaryFixedDim: const Color(0xFF2B7FFF),
    buttonOnPrimary: const Color(0xFFFFFFFF),
    buttonSecondary: const Color(0xFFFFFFFF),
    buttonSecondaryFixed: const Color(0xFFFFFFFF),
    buttonSecondaryFixedDim: const Color(0xFFFFFFFF),
    buttonOnSecondary: const Color(0xFF0A0A0A),
    buttonTertiary: const Color(0xFF030213),
    buttonTertiaryFixed: const Color(0xFF030213),
    buttonTertiaryFixedDim: const Color(0xFF030213),
    buttonOnTertiary: const Color(0xFFFFFFFF),
    buttonDanger: const Color(0xFFD4183D),
    buttonOnDanger: const Color(0xFFFFFFFF),
    buttonBorder: const Color(0xFFD1D5DC),
    buttonDisable: const Color(0xFFECEEF2),
    buttonOnDisable: const Color(0xFFA3A3A3),
    buttonShadow: const Color(0x99AD46FF),
    inputBackground: const Color(0xFFFFFFFF),
    inputBorder: const Color(0xFFE5E7EB),
    inputFocusedBorder: const Color(0xFFA3A3A3),
    inputErrorBorder: const Color(0xFFD4183D),
    inputLabel: const Color(0xFF364153),
    inputHint: const Color(0xFF717182),
    inputText: const Color(0xFF0A0A0A),
    inputErrorText: const Color(0xFFEC003F),
    dropdownMenuBackground: const Color(0xFF15151B),
    dropdownMenuShadow: const Color(0x1AFFFFFF),
    dropdownMenuText: const Color(0xFF7D8594),
    dropdownMenuSelectedText: const Color(0xFFAD46FF),
    chipBackground: const Color(0x66FFFFFF),
    chipSelectedBackground: const Color(0xFF9810FA),
    chipText: const Color(0xFFFFFFFF),
    chipSelectedText: const Color(0xFF0A0A0A),
    chipShadow: const Color(0x1A000000),
    chipSelectedBorder: const Color(0xFF9810FA),
    dialogBackground: const Color(0xFFFFFFFF),
    dialogTitle: const Color(0xFF0A0A0A),
    dialogContent: const Color(0xFF4A5565),
    snackbarBackground: const Color(0xFFFFFFFF),
    snackbarText: const Color(0xFF0A0A0A),
    snackbarAction: const Color(0xFF9810FA),
    listTileBackground: const Color(0xFFFFFFFF),
    listTileSelectedBackground: const Color(0xFFFFFFFF),
    listTileSelected: const Color(0xFFFFFFFF),
    listTileTitle: const Color(0xFF0A0A0A),
    listTileSubtitle: const Color(0xFF4A5565),
    listTileIcon: const Color(0xFF0A0A0A),
    listTileBorder: const Color(0xFFE5E7EB),
    expansionTileBackground: const Color(0xFFFFFFFF),
    expansionTileCollapsedBackground: const Color(0xFFFFFFFF),
    expansionTileText: const Color(0xFF101828),
    expansionTileCollapsedText: const Color(0xFF101828),
    expansionTileIcon: const Color(0xFF101828),
    expansionTileCollapsedIcon: const Color(0xFF101828),
    expansionTileBorder: const Color(0xFFE5E7EB),
    expansionTileCollapsedBorder: const Color(0xFFE5E7EB),
    tabLabel: const Color(0xFFFFFFFF),
    tabUnselectedLabel: const Color(0xFF4A5565),
    tabIndicator: const Color(0xFF9810FA),
    tabDivider: const Color(0x00FFFFFF),
    switchActiveTrack: const Color(0xFF00C950),
    switchInactiveTrack: const Color(0xFFECECF0),
    switchActiveThumb: const Color(0xFFFFFFFF),
    switchInactiveThumb: const Color(0xFFFFFFFF),
    checkboxChecked: const Color(0xFFAD46FF),
    checkboxUnchecked: const Color(0xFF4A5565),
    checkboxCheckmark: const Color(0xFFFFFFFF),
    radioSelected: const Color(0xFFAD46FF),
    radioUnselected: const Color(0xFF4A5565),
    sliderActive: const Color(0xFF030213),
    sliderInactive: const Color(0xFFECECF0),
    sliderThumb: const Color(0xFFFFFFFF),
    progressIndicator: const Color(0xFF00C950),
    progressBackground: const Color(0xFFFFFFFF),
    badgeBackground: const Color(0xFFD4183D),
    badgeText: const Color(0xFFFFFFFF),
  );

  factory ColorPalette.dark() => ColorPalette(
    primary: const Color(0xFFAD46FF),
    inversePrimary: const Color(0xFF1A0A2E),
    onPrimary: const Color(0xFF1A0A2E),
    primaryContainer: const Color(0xFF2D1B4E),
    primaryLight: const Color(0xFFC47AFF),
    primaryDark: const Color(0xFF8C00FF),
    primaryFixed: const Color(0xFFAD46FF),
    primaryFixedDim: const Color(0xFFC47AFF),
    secondary: const Color(0xFF5CA3FF),
    onSecondary: const Color(0xFF0A1A2E),
    secondaryContainer: const Color(0xFF1A3A5E),
    secondaryFixed: const Color(0xFF5CA3FF),
    secondaryFixedDim: const Color(0xFF3D7FFF),
    tertiary: const Color(0xFFFF8A9E),
    onTertiary: const Color(0xFF2E0A14),
    tertiaryContainer: const Color(0xFF3D1A24),
    tertiaryFixed: const Color(0xFFFF8A9E),
    tertiaryFixedDim: const Color(0xFFFF637E),
    surface: const Color(0xFF1A1A2E),
    inverseSurface: const Color(0xFF0A0A14),
    onSurface: const Color(0xFFE8E8F0),
    highlight: const Color(0xFF252535),
    scaffold: const Color(0xFF0F0F1E),
    card: const Color(0xFF1F1F2E),
    shadow: const Color(0x40000000),
    icon: const Color(0xFFF5F5F5),
    headline: const Color(0xFFF5F5F5),
    paragraph: const Color(0xFFC9D1D9),
    subtitle: const Color(0xFFB5BAC5),
    hint: const Color(0xFF8E8E9D),
    outline: const Color(0xFF3A3A4A),
    outlineVariant: const Color(0xFF5C5C6C),
    divider: const Color(0xFF2A2A3A),
    disable: const Color(0xFF2D2D3D),
    error: const Color(0xFFFF3D5C),
    onError: const Color(0xFF1A0A0F),
    warning: const Color(0xFFFFE84A),
    success: const Color(0xFF00D452),
    info: const Color(0xFF3D7FFF),
    rating: const Color(0xFFFFB700),
    premium: const Color(0xFFFFE84A),
    badge: const Color(0xFFE63D5C),
    appBarBackground: const Color(0x991A1A2E),
    appBarForeground: const Color(0xFFF5F5F5),
    appBarBorder: const Color(0xFF3A3A4A),
    appBarShadow: const Color(0x00000000),
    drawerScrim: const Color(0xFF000000),
    drawerShadow: const Color(0x40FFFFFF),
    bottomNavBackground: const Color(0x991A1A2E),
    bottomNavSelected: const Color(0xFFAD46FF),
    bottomNavUnselected: const Color(0xFF8E8E9D),
    cardBackground: const Color(0xFF1F1F2E),
    cardBorder: const Color(0xFF3A3A4A),
    cardShadow: const Color(0x40000000),
    bottomSheetBackground: const Color(0xFF1F1F2E),
    bottomSheetShadow: const Color(0x40FFFFFF),
    bottomSheetDragHandle: const Color(0xFF4A4A5A),
    buttonPrimary: const Color(0xFFAD46FF),
    buttonPrimaryFixed: const Color(0xFFAD46FF),
    buttonPrimaryFixedDim: const Color(0xFF5CA3FF),
    buttonOnPrimary: const Color(0xFF1A0A2E),
    buttonSecondary: const Color(0xFF1F1F2E),
    buttonSecondaryFixed: const Color(0xFF1F1F2E),
    buttonSecondaryFixedDim: const Color(0xFF1F1F2E),
    buttonOnSecondary: const Color(0xFFF5F5F5),
    buttonTertiary: const Color(0xFFE8E8F0),
    buttonTertiaryFixed: const Color(0xFFE8E8F0),
    buttonTertiaryFixedDim: const Color(0xFFE8E8F0),
    buttonOnTertiary: const Color(0xFF1A0A2E),
    buttonDanger: const Color(0xFFD4183D),
    buttonOnDanger: const Color(0xFFFFFFFF),
    buttonBorder: const Color(0xFF2A2A38),
    buttonDisable: const Color(0xFF2D2D3D),
    buttonOnDisable: const Color(0xFFA3A3A3),
    buttonShadow: const Color(0x50000000),
    inputBackground: const Color(0xFF1F1F2E),
    inputBorder: const Color(0xFF3A3A4A),
    inputFocusedBorder: const Color(0xFF5C5C6C),
    inputErrorBorder: const Color(0xFFE63D5C),
    inputLabel: const Color(0xFFC9D1D9),
    inputHint: const Color(0xFF8E8E9D),
    inputText: const Color(0xFFF5F5F5),
    inputErrorText: const Color(0xFFFF6E7C),
    dropdownMenuBackground: const Color(0xFF15151B),
    dropdownMenuShadow: const Color(0x1AFFFFFF),
    dropdownMenuText: const Color(0xFF7D8594),
    dropdownMenuSelectedText: const Color(0xFFAD46FF),
    chipBackground: const Color(0x661F1F2E),
    chipSelectedBackground: const Color(0xFFAD46FF),
    chipText: const Color(0xFFF5F5F5),
    chipSelectedText: const Color(0xFF1A0A2E),
    chipShadow: const Color(0x1A000000),
    chipSelectedBorder: const Color(0xFF9810FA),
    dialogBackground: const Color(0xFF1F1F2E),
    dialogTitle: const Color(0xFFF5F5F5),
    dialogContent: const Color(0xFFB5BAC5),
    snackbarBackground: const Color(0xFF1F1F2E),
    snackbarText: const Color(0xFFF5F5F5),
    snackbarAction: const Color(0xFFAD46FF),
    listTileBackground: const Color(0xFF1F1F2E),
    listTileSelectedBackground: const Color(0xFF1F1F2E),
    listTileSelected: const Color(0xFF252535),
    listTileTitle: const Color(0xFFF5F5F5),
    listTileSubtitle: const Color(0xFFB5BAC5),
    listTileIcon: const Color(0xFFF5F5F5),
    listTileBorder: const Color(0xFF2A2A38),
    tabLabel: const Color(0xFFF5F5F5),
    tabUnselectedLabel: const Color(0xFFB5BAC5),
    tabIndicator: const Color(0xFFAD46FF),
    tabDivider: const Color(0x00FFFFFF),
    switchActiveTrack: const Color(0xFF00D452),
    switchInactiveTrack: const Color(0xFF2D2D3D),
    switchActiveThumb: const Color(0xFF1A0A2E),
    switchInactiveThumb: const Color(0xFF1A0A2E),
    checkboxChecked: const Color(0xFFAD46FF),
    checkboxUnchecked: const Color(0xFFB5BAC5),
    checkboxCheckmark: const Color(0xFF1A0A2E),
    radioSelected: const Color(0xFFAD46FF),
    radioUnselected: const Color(0xFFB5BAC5),
    sliderActive: const Color(0xFFE8E8F0),
    sliderInactive: const Color(0xFF2D2D3D),
    sliderThumb: const Color(0xFF1A0A2E),
    progressIndicator: const Color(0xFF00D452),
    progressBackground: const Color(0xFF1F1F2E),
    badgeBackground: const Color(0xFFE63D5C),
    badgeText: const Color(0xFF1A0A2E),
  );

  factory ColorPalette.system() =>
      appSettings.isDarkMode ? ColorPalette.dark() : ColorPalette.light();
}
