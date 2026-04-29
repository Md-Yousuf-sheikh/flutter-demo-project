import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../helpers/theme_loader.dart';
import '../styles/colour.dart';
import '../utils/constants.dart';

ThemeData themeOf(ThemeMode mode) {
  ColorPalette colorPalette = ThemeLoader.getColorPalette(mode);

  return ThemeData(
    fontFamily: kFontFamily,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    useMaterial3: true,
    colorScheme: ColorScheme(
      brightness: mode == ThemeMode.light ? Brightness.light : Brightness.dark,
      primary: colorPalette.primary,
      onPrimary: colorPalette.onPrimary,
      inversePrimary: colorPalette.inversePrimary,
      primaryContainer: colorPalette.primaryContainer,
      primaryFixed: colorPalette.primaryFixed ?? colorPalette.primary,
      primaryFixedDim: colorPalette.primaryFixedDim ?? colorPalette.primary,
      onPrimaryFixed: colorPalette.onPrimary,
      onPrimaryFixedVariant: colorPalette.onPrimary,
      secondary: colorPalette.secondary,
      onSecondary: colorPalette.onSecondary,
      secondaryContainer: colorPalette.secondaryContainer,
      secondaryFixed: colorPalette.secondaryFixed ?? colorPalette.secondary,
      secondaryFixedDim:
          colorPalette.secondaryFixedDim ?? colorPalette.secondary,
      onSecondaryFixed: colorPalette.onSecondary,
      onSecondaryFixedVariant: colorPalette.onSecondary,
      tertiary: colorPalette.tertiary,
      onTertiary: colorPalette.onTertiary,
      tertiaryContainer: colorPalette.tertiaryContainer,
      tertiaryFixed: colorPalette.tertiaryFixed ?? colorPalette.tertiary,
      tertiaryFixedDim: colorPalette.tertiaryFixedDim ?? colorPalette.tertiary,
      onTertiaryFixed: colorPalette.onTertiary,
      onTertiaryFixedVariant: colorPalette.onTertiary,
      surface: colorPalette.surface,
      onSurface: colorPalette.onSurface,
      inverseSurface: colorPalette.inverseSurface,
      error: colorPalette.error,
      onError: colorPalette.onError,
      shadow: colorPalette.shadow,
      outline: colorPalette.outline,
      outlineVariant: colorPalette.outlineVariant,
      surfaceTint: colorPalette.surface,
    ),
    highlightColor: colorPalette.highlight,
    canvasColor: colorPalette.surface,
    primaryColor: colorPalette.primary,
    primaryColorLight: colorPalette.primaryLight,
    primaryColorDark: colorPalette.primaryDark,
    dividerColor: colorPalette.divider,
    shadowColor: colorPalette.shadow,
    scaffoldBackgroundColor: colorPalette.scaffold,
    cardColor: colorPalette.card,
    hintColor: colorPalette.hint,
    disabledColor: colorPalette.disable,
    iconTheme: IconThemeData(color: colorPalette.icon, size: 24.r),
    appBarTheme: const AppBarTheme().copyWith(
      centerTitle: true,
      backgroundColor: colorPalette.appBarBackground ?? colorPalette.scaffold,
      foregroundColor: colorPalette.appBarForeground ?? colorPalette.icon,
      surfaceTintColor: colorPalette.appBarBackground ?? colorPalette.scaffold,
      shadowColor: colorPalette.appBarShadow,
      shape: colorPalette.appBarBorder == null
          ? null
          : Border(
              bottom: BorderSide(
                color: colorPalette.appBarBorder!,
                strokeAlign: BorderSide.strokeAlignInside,
                width: 1.r,
              ),
            ),
      iconTheme: IconThemeData(
        size: 20.r,
        color: colorPalette.appBarForeground ?? colorPalette.icon,
      ),
      actionsIconTheme: IconThemeData(
        size: 20.r,
        color: colorPalette.appBarForeground ?? colorPalette.icon,
      ),
      titleTextStyle: TextStyle(
        fontSize: 16.sp,
        color: colorPalette.appBarForeground ?? colorPalette.headline,
        fontWeight: FontWeight.w500,
      ),
    ),
    drawerTheme: const DrawerThemeData().copyWith(
      backgroundColor: colorPalette.drawerBackground,
      surfaceTintColor: colorPalette.drawerBackground,
      scrimColor: colorPalette.drawerScrim,
      shadowColor: colorPalette.drawerShadow,
      shape: RoundedRectangleBorder(),
      endShape: RoundedRectangleBorder(),
    ),
    dropdownMenuTheme: const DropdownMenuThemeData().copyWith(
      textStyle: TextStyle(
        fontSize: 12.sp,
        color: colorPalette.dropdownMenuText ?? colorPalette.paragraph,
        height: 1.33,
        fontWeight: FontWeight.w400,
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          colorPalette.dropdownMenuBackground,
        ),
        shadowColor: WidgetStatePropertyAll(colorPalette.dropdownMenuShadow),
      ),
      inputDecorationTheme: const InputDecorationTheme().copyWith(
        filled: true,
        fillColor: colorPalette.inputBackground ?? colorPalette.surface,
        hintStyle: TextStyle(
          fontSize: 16.sp,
          color: colorPalette.inputHint ?? colorPalette.hint,
          letterSpacing: -0.31,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: TextStyle(
          fontSize: 16.sp,
          color: colorPalette.inputText ?? colorPalette.paragraph,
          letterSpacing: -0.31,
          fontWeight: FontWeight.w400,
        ),
        errorStyle: TextStyle(
          fontSize: 11.sp,
          color: colorPalette.inputErrorText ?? colorPalette.error,
          letterSpacing: -0.15,
          fontWeight: FontWeight.w400,
        ),
        floatingLabelStyle: TextStyle(
          fontSize: 14.sp,
          color: colorPalette.inputLabel ?? colorPalette.headline,
          letterSpacing: -0.15,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(
            color: colorPalette.inputBorder ?? colorPalette.outline,
            width: 1.r,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(
            color: colorPalette.inputBorder ?? colorPalette.outline,
            width: 1.r,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(
            color: colorPalette.inputFocusedBorder ?? colorPalette.primary,
            width: 1.5.r,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(
            color: colorPalette.inputErrorBorder ?? colorPalette.error,
            width: 1.r,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(
            color: colorPalette.inputErrorBorder ?? colorPalette.error,
            width: 1.5.r,
          ),
        ),
      ),
    ),
    tabBarTheme: const TabBarThemeData().copyWith(
      labelColor: colorPalette.tabLabel ?? colorPalette.onPrimary,
      unselectedLabelColor:
          colorPalette.tabUnselectedLabel ?? colorPalette.subtitle,
      dividerColor: colorPalette.tabDivider ?? Colors.transparent,
      tabAlignment: TabAlignment.start,
      indicatorColor: colorPalette.tabIndicator ?? colorPalette.primary,
      indicator: BoxDecoration(
        color: colorPalette.tabIndicator ?? colorPalette.primary,
        borderRadius: BorderRadius.circular(12.r),
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      unselectedLabelStyle: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
      ),
    ),
    switchTheme: const SwitchThemeData().copyWith(
      trackOutlineWidth: WidgetStateProperty.all(0),
      thumbColor: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colorPalette.switchActiveThumb ?? colorPalette.onPrimary
            : colorPalette.switchInactiveThumb ?? colorPalette.onPrimary,
      ),
      trackColor: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colorPalette.switchActiveTrack ?? colorPalette.primary
            : colorPalette.switchInactiveTrack ?? colorPalette.outline,
      ),
    ),
    expansionTileTheme: const ExpansionTileThemeData().copyWith(
      backgroundColor:
          colorPalette.expansionTileBackground ?? colorPalette.surface,
      collapsedBackgroundColor:
          colorPalette.expansionTileCollapsedBackground ?? colorPalette.surface,
      textColor: colorPalette.expansionTileText ?? colorPalette.headline,
      collapsedTextColor:
          colorPalette.expansionTileCollapsedText ?? colorPalette.headline,
      iconColor: colorPalette.expansionTileIcon ?? colorPalette.icon,
      collapsedIconColor:
          colorPalette.expansionTileCollapsedIcon ?? colorPalette.icon,
      shape: colorPalette.expansionTileBorder == null
          ? null
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
              side: colorPalette.expansionTileBorder == null
                  ? BorderSide.none
                  : BorderSide(
                      color: colorPalette.expansionTileBorder!,
                      strokeAlign: BorderSide.strokeAlignInside,
                      width: 1.r,
                    ),
            ),
      collapsedShape: colorPalette.expansionTileCollapsedBorder == null
          ? null
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
              side: BorderSide(
                color: colorPalette.expansionTileCollapsedBorder!,
                strokeAlign: BorderSide.strokeAlignInside,
                width: 1.r,
              ),
            ),
      tilePadding: EdgeInsets.symmetric(horizontal: 12.w),
      childrenPadding: EdgeInsets.symmetric(horizontal: 8.w),
    ),
    listTileTheme: const ListTileThemeData().copyWith(
      tileColor: colorPalette.listTileBackground ?? colorPalette.card,
      selectedTileColor:
          colorPalette.listTileSelectedBackground ?? colorPalette.card,
      selectedColor: colorPalette.listTileSelected ?? colorPalette.primary,
      iconColor: colorPalette.listTileIcon ?? colorPalette.icon,
      minLeadingWidth: 56.w,
      minVerticalPadding: 16.r,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.r),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: colorPalette.listTileBorder == null
            ? BorderSide.none
            : BorderSide(
                color: colorPalette.listTileBorder!,
                strokeAlign: BorderSide.strokeAlignInside,
                width: 1.r,
              ),
      ),
      titleTextStyle: TextStyle(
        fontSize: 16.sp,
        color: colorPalette.listTileTitle ?? colorPalette.headline,
        letterSpacing: -0.31,
        fontWeight: FontWeight.w500,
      ),
      subtitleTextStyle: TextStyle(
        fontSize: 14.sp,
        color: colorPalette.listTileSubtitle ?? colorPalette.subtitle,
        fontWeight: FontWeight.w400,
      ),
    ),
    chipTheme: const ChipThemeData().copyWith(
      backgroundColor: colorPalette.chipBackground,
      selectedColor: colorPalette.chipSelectedBackground,
      checkmarkColor: colorPalette.onPrimary,
      shadowColor: colorPalette.chipShadow,
      shape: StadiumBorder(
        side: colorPalette.chipBorder == null
            ? BorderSide.none
            : BorderSide(color: colorPalette.chipBorder!, width: 0.5.r),
      ),
      labelStyle: TextStyle(
        fontSize: 10.sp,
        color: colorPalette.chipText ?? colorPalette.headline,
        fontWeight: FontWeight.w500,
      ),
      secondaryLabelStyle: TextStyle(
        fontSize: 10.sp,
        color: colorPalette.chipSelectedText ?? colorPalette.onPrimary,
        fontWeight: FontWeight.w500,
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData().copyWith(
      color: colorPalette.progressIndicator ?? colorPalette.primary,
      circularTrackColor:
          colorPalette.progressIndicator ?? colorPalette.primary,
      linearTrackColor: colorPalette.progressIndicator ?? colorPalette.divider,
      refreshBackgroundColor:
          colorPalette.progressBackground ?? colorPalette.surface,
      stopIndicatorColor: colorPalette.error,
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colorPalette.radioSelected ?? colorPalette.primary
            : colorPalette.radioUnselected ?? colorPalette.outline,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      visualDensity: const VisualDensity(horizontal: -4),
      fillColor: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colorPalette.checkboxChecked ?? colorPalette.primary
            : Colors.transparent,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
      checkColor: WidgetStateProperty.resolveWith<Color?>(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colorPalette.checkboxCheckmark ?? colorPalette.onPrimary
            : Colors.transparent,
      ),
      side: WidgetStateBorderSide.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? BorderSide(
                color: colorPalette.checkboxChecked ?? colorPalette.primary,
                strokeAlign: BorderSide.strokeAlignInside,
                width: 1.r,
              )
            : BorderSide(
                color: colorPalette.checkboxUnchecked ?? colorPalette.outline,
                strokeAlign: BorderSide.strokeAlignInside,
                width: 1.r,
              ),
      ),
    ),
    cardTheme: const CardThemeData().copyWith(
      clipBehavior: Clip.antiAlias,
      color: colorPalette.cardBackground ?? colorPalette.card,
      surfaceTintColor: colorPalette.cardBackground ?? colorPalette.card,
      shadowColor: colorPalette.cardShadow ?? colorPalette.shadow,
      elevation: 2,
      margin: EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: colorPalette.cardBorder ?? colorPalette.outline,
          strokeAlign: BorderSide.strokeAlignInside,
          width: 0.52.r,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle().copyWith(
        shape: WidgetStatePropertyAll(const StadiumBorder()),
        textStyle: WidgetStatePropertyAll(
          TextStyle(
            fontSize: 12.sp,
            color: colorPalette.headline,
            fontWeight: FontWeight.w400,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    ),
    dividerTheme: const DividerThemeData().copyWith(
      color: colorPalette.divider,
      thickness: 1.r,
    ),
    snackBarTheme: const SnackBarThemeData().copyWith(
      backgroundColor: colorPalette.snackbarBackground ?? colorPalette.surface,
      contentTextStyle: TextStyle(
        fontSize: 14.sp,
        color: colorPalette.snackbarText ?? colorPalette.paragraph,
        fontWeight: FontWeight.w400,
        overflow: TextOverflow.ellipsis,
      ),
      elevation: 2,
      actionTextColor: colorPalette.snackbarAction ?? colorPalette.primary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return colorPalette.buttonDisable ?? colorPalette.disable;
          }
          return colorPalette.buttonSecondary ?? colorPalette.onPrimary;
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> states,
        ) {
          return colorPalette.buttonOnSecondary ?? colorPalette.headline;
        }),
        shape: WidgetStateProperty.all(const StadiumBorder()),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: 16.w),
        ),
        textStyle: WidgetStateProperty.all(
          TextStyle(
            fontSize: 12.sp,
            color: colorPalette.buttonOnSecondary ?? colorPalette.headline,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
    buttonTheme: const ButtonThemeData().copyWith(
      shape: StadiumBorder(),
      colorScheme: ColorScheme(
        brightness: mode == ThemeMode.light
            ? Brightness.light
            : Brightness.dark,
        primary: colorPalette.buttonPrimary ?? colorPalette.primary,
        primaryFixed: colorPalette.buttonPrimaryFixed ?? colorPalette.primary,
        primaryFixedDim:
            colorPalette.buttonPrimaryFixedDim ?? colorPalette.primary,
        onPrimary: colorPalette.buttonOnPrimary ?? colorPalette.onPrimary,
        secondary: colorPalette.buttonSecondary ?? colorPalette.tertiary,
        secondaryFixed:
            colorPalette.buttonSecondaryFixed ?? colorPalette.secondary,
        secondaryFixedDim:
            colorPalette.buttonSecondaryFixedDim ?? colorPalette.secondary,
        onSecondary: colorPalette.buttonOnSecondary ?? colorPalette.onTertiary,
        tertiary: colorPalette.buttonTertiary ?? colorPalette.tertiary,
        tertiaryFixed:
            colorPalette.buttonTertiaryFixed ?? colorPalette.tertiary,
        tertiaryFixedDim:
            colorPalette.buttonTertiaryFixedDim ?? colorPalette.tertiary,
        onTertiary: colorPalette.buttonOnTertiary ?? colorPalette.onTertiary,
        error: colorPalette.buttonDanger ?? colorPalette.error,
        onError: colorPalette.buttonOnDanger ?? colorPalette.onError,
        surface: colorPalette.buttonDisable ?? colorPalette.surface,
        onSurface: colorPalette.buttonOnDisable ?? colorPalette.onSurface,
        shadow: colorPalette.buttonShadow ?? colorPalette.shadow,
        outline: colorPalette.buttonBorder ?? colorPalette.outline,
      ),
      textTheme: ButtonTextTheme.primary,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData().copyWith(
      backgroundColor: colorPalette.buttonPrimary ?? colorPalette.primary,
      foregroundColor: colorPalette.buttonOnPrimary ?? colorPalette.onPrimary,
      elevation: 2,
      focusElevation: 2,
      hoverElevation: 2,
      highlightElevation: 2,
      iconSize: 18.sp,
      shape: const StadiumBorder(),
    ),
    bottomSheetTheme: const BottomSheetThemeData().copyWith(
      clipBehavior: Clip.antiAlias,
      showDragHandle: true,
      backgroundColor:
          colorPalette.bottomSheetBackground ?? colorPalette.surface,
      surfaceTintColor:
          colorPalette.bottomSheetBackground ?? colorPalette.surface,
      shadowColor: colorPalette.bottomSheetShadow,
      dragHandleColor:
          colorPalette.bottomSheetDragHandle ?? colorPalette.outline,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData().copyWith(
      type: BottomNavigationBarType.fixed,
      backgroundColor: colorPalette.bottomNavBackground ?? Colors.transparent,
      elevation: 0,
      unselectedItemColor:
          colorPalette.bottomNavUnselected ?? colorPalette.paragraph,
      selectedItemColor: colorPalette.bottomNavSelected ?? colorPalette.primary,
      showUnselectedLabels: true,
      selectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        color: colorPalette.bottomNavSelected ?? colorPalette.primary,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 12.sp,
        color: colorPalette.bottomNavUnselected ?? colorPalette.paragraph,
        fontWeight: FontWeight.w400,
      ),
    ),
    textTheme: TextTheme(
      // Display styles - Largest text on screen
      displayLarge: TextStyle(
        fontSize: 48.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.35,
        color: colorPalette.headline,
      ),
      displayMedium: TextStyle(
        fontSize: 30.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
        color: colorPalette.headline,
      ),
      displaySmall: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.07,
        color: colorPalette.headline,
      ),
      // Headline styles - High-emphasis text
      headlineLarge: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.07,
        color: colorPalette.headline,
      ),
      headlineMedium: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.44,
        color: colorPalette.headline,
      ),
      headlineSmall: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.31,
        color: colorPalette.paragraph,
      ),
      // Title styles - Medium-emphasis text
      titleLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.07,
        color: colorPalette.headline,
      ),
      titleMedium: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.31,
        height: 1.4,
        color: colorPalette.subtitle,
      ),
      titleSmall: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: colorPalette.headline,
      ),
      // Body styles - Main content text
      bodyLarge: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: colorPalette.headline,
      ),
      bodyMedium: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.15,
        color: colorPalette.subtitle,
      ),
      bodySmall: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: colorPalette.subtitle,
      ),
      // Label styles - Button text, chips, etc.
      labelLarge: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: colorPalette.headline,
      ),
      labelMedium: TextStyle(
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
        color: colorPalette.subtitle,
      ),
      labelSmall: TextStyle(
        fontSize: 8.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.6,
        color: colorPalette.subtitle,
      ),
    ),
    dialogTheme: const DialogThemeData().copyWith(
      backgroundColor: colorPalette.dialogBackground ?? colorPalette.surface,
      titleTextStyle: TextStyle(
        fontSize: 30.sp,
        color: colorPalette.dialogTitle ?? colorPalette.headline,
        letterSpacing: 0.4,
        fontWeight: FontWeight.w500,
      ),
      contentTextStyle: TextStyle(
        fontSize: 16.sp,
        color: colorPalette.dialogContent ?? colorPalette.paragraph,
        letterSpacing: -0.31,
        height: 1.4,
        fontWeight: FontWeight.w400,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme().copyWith(
      filled: true,
      fillColor: colorPalette.inputBackground ?? colorPalette.surface,
      hintStyle: TextStyle(
        fontSize: 16.sp,
        color: colorPalette.inputHint ?? colorPalette.hint,
        letterSpacing: -0.31,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: TextStyle(
        fontSize: 16.sp,
        color: colorPalette.inputText ?? colorPalette.paragraph,
        letterSpacing: -0.31,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: TextStyle(
        fontSize: 11.sp,
        color: colorPalette.inputErrorText ?? colorPalette.error,
        letterSpacing: -0.15,
        fontWeight: FontWeight.w400,
      ),
      floatingLabelStyle: TextStyle(
        fontSize: 14.sp,
        color: colorPalette.inputLabel ?? colorPalette.headline,
        letterSpacing: -0.15,
        fontWeight: FontWeight.w500,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(
          color: colorPalette.inputBorder ?? colorPalette.outline,
          width: 1.r,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(
          color: colorPalette.inputBorder ?? colorPalette.outline,
          width: 1.r,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(
          color: colorPalette.inputFocusedBorder ?? colorPalette.primary,
          width: 1.5.r,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(
          color: colorPalette.inputErrorBorder ?? colorPalette.error,
          width: 1.r,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(
          color: colorPalette.inputErrorBorder ?? colorPalette.error,
          width: 1.5.r,
        ),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: colorPalette.sliderActive ?? colorPalette.primary,
      inactiveTrackColor: colorPalette.sliderInactive ?? colorPalette.outline,
      thumbColor: colorPalette.sliderThumb ?? colorPalette.onPrimary,
      overlayColor: (colorPalette.sliderActive ?? colorPalette.primary)
          .withValues(alpha: 0.2),
      valueIndicatorTextStyle: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
      ),
      trackHeight: 15.r,
      rangeThumbShape: RoundRangeSliderThumbShape(
        enabledThumbRadius: 8.r,
        disabledThumbRadius: 8.r,
        elevation: 1.r,
      ),
      overlayShape: SliderComponentShape.noThumb,
    ),
    badgeTheme: BadgeThemeData(
      backgroundColor: colorPalette.badgeBackground ?? colorPalette.badge,
      textColor: colorPalette.badgeText ?? colorPalette.onPrimary,
      textStyle: TextStyle(
        fontSize: 10.sp,
        fontWeight: FontWeight.w500,
        height: 1,
      ),
      padding: EdgeInsets.all(4.r),
      offset: Offset(0, 2.h),
    ),
  );
}
