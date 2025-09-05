import 'package:flutter/material.dart';
import 'design_tokens.dart';

/// Modern enterprise component styles
class ComponentStyles {
  ComponentStyles._();

  // ========== CARD STYLES ==========
  static CardThemeData get cardTheme => CardThemeData(
    elevation: DesignTokens.elevation1,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
    ),
    margin: const EdgeInsets.all(DesignTokens.space2),
    clipBehavior: Clip.antiAlias,
  );

  static CardThemeData get elevatedCardTheme => CardThemeData(
    elevation: DesignTokens.elevation3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
    ),
    margin: const EdgeInsets.all(DesignTokens.space2),
    clipBehavior: Clip.antiAlias,
  );

  // ========== BUTTON STYLES ==========
  static ElevatedButtonThemeData get elevatedButtonTheme => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: DesignTokens.elevation1,
      padding: const EdgeInsets.symmetric(
        horizontal: DesignTokens.space6,
        vertical: DesignTokens.space3,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      ),
      textStyle: const TextStyle(
        fontSize: DesignTokens.fontSizeBase,
        fontWeight: DesignTokens.fontWeightMedium,
      ),
    ),
  );

  static FilledButtonThemeData get filledButtonTheme => FilledButtonThemeData(
    style: FilledButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignTokens.space6,
        vertical: DesignTokens.space3,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      ),
      textStyle: const TextStyle(
        fontSize: DesignTokens.fontSizeBase,
        fontWeight: DesignTokens.fontWeightMedium,
      ),
    ),
  );

  static OutlinedButtonThemeData get outlinedButtonTheme => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignTokens.space6,
        vertical: DesignTokens.space3,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      ),
      side: const BorderSide(width: 1.5),
      textStyle: const TextStyle(
        fontSize: DesignTokens.fontSizeBase,
        fontWeight: DesignTokens.fontWeightMedium,
      ),
    ),
  );

  static TextButtonThemeData get textButtonTheme => TextButtonThemeData(
    style: TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignTokens.space4,
        vertical: DesignTokens.space2,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
      ),
      textStyle: const TextStyle(
        fontSize: DesignTokens.fontSizeBase,
        fontWeight: DesignTokens.fontWeightMedium,
      ),
    ),
  );

  // ========== INPUT FIELD STYLES ==========
  static InputDecorationTheme get inputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: Colors.transparent,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
        width: 1.0,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
        width: 1.0,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFF3B82F6),
        width: 2.0,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFEF4444),
        width: 1.0,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFEF4444),
        width: 2.0,
      ),
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: DesignTokens.space4,
      vertical: DesignTokens.space3,
    ),
    labelStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
    hintStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      color: Color(0xFF94A3B8),
    ),
  );

  // ========== APP BAR STYLES ==========
  static AppBarTheme get appBarTheme => const AppBarTheme(
    elevation: DesignTokens.elevation0,
    centerTitle: false,
    titleSpacing: DesignTokens.space4,
    toolbarHeight: 64.0,
    titleTextStyle: TextStyle(
      fontSize: DesignTokens.fontSizeLg,
      fontWeight: DesignTokens.fontWeightSemibold,
    ),
  );

  // ========== BOTTOM NAVIGATION STYLES ==========
  static BottomNavigationBarThemeData get bottomNavigationBarTheme => const BottomNavigationBarThemeData(
    elevation: DesignTokens.elevation2,
    type: BottomNavigationBarType.fixed,
    selectedLabelStyle: TextStyle(
      fontSize: DesignTokens.fontSizeXs,
      fontWeight: DesignTokens.fontWeightMedium,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: DesignTokens.fontSizeXs,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
  );

  // ========== TAB BAR STYLES ==========
  static TabBarThemeData get tabBarTheme => const TabBarThemeData(
    indicatorSize: TabBarIndicatorSize.tab,
    labelStyle: TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightMedium,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
  );

  // ========== CHIP STYLES ==========
  static ChipThemeData get chipTheme => ChipThemeData(
    backgroundColor: const Color(0xFFF1F5F9),
    selectedColor: const Color(0xFF3B82F6),
    disabledColor: const Color(0xFFF1F5F9),
    labelStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusXl),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: DesignTokens.space3,
      vertical: DesignTokens.space1,
    ),
  );

  // ========== DIVIDER STYLES ==========
  static DividerThemeData get dividerTheme => const DividerThemeData(
    thickness: 1.0,
    space: 1.0,
    color: Color(0xFFE2E8F0),
  );

  // ========== LIST TILE STYLES ==========
  static ListTileThemeData get listTileTheme => const ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: DesignTokens.space4,
      vertical: DesignTokens.space2,
    ),
    titleTextStyle: TextStyle(
      fontSize: DesignTokens.fontSizeBase,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
    subtitleTextStyle: TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
  );

  // ========== FLOATING ACTION BUTTON STYLES ==========
  static FloatingActionButtonThemeData get floatingActionButtonTheme => const FloatingActionButtonThemeData(
    elevation: DesignTokens.elevation3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(DesignTokens.radiusLg),
      ),
    ),
  );

  // ========== DIALOG STYLES ==========
  static DialogThemeData get dialogTheme => DialogThemeData(
    elevation: DesignTokens.elevation5,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusLg),
    ),
    titleTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeLg,
      fontWeight: DesignTokens.fontWeightSemibold,
    ),
    contentTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeBase,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
  );

  // ========== SNACKBAR STYLES ==========
  static SnackBarThemeData get snackBarTheme => SnackBarThemeData(
    elevation: DesignTokens.elevation3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
    ),
    behavior: SnackBarBehavior.floating,
    contentTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
    ),
  );

  // ========== PROGRESS INDICATOR STYLES ==========
  static ProgressIndicatorThemeData get progressIndicatorTheme => const ProgressIndicatorThemeData(
    linearTrackColor: Color(0xFFE2E8F0),
    circularTrackColor: Color(0xFFE2E8F0),
  );

  // ========== SWITCH STYLES ==========
  static SwitchThemeData get switchTheme => SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF3B82F6);
      }
      return const Color(0xFF94A3B8);
    }),
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF3B82F6).withValues(alpha: 0.3);
      }
      return const Color(0xFFE2E8F0);
    }),
  );

  // ========== CHECKBOX STYLES ==========
  static CheckboxThemeData get checkboxTheme => CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
    ),
    checkColor: WidgetStateProperty.all(Colors.white),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF3B82F6);
      }
      return Colors.transparent;
    }),
  );

  // ========== RADIO STYLES ==========
  static RadioThemeData get radioTheme => RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF3B82F6);
      }
      return const Color(0xFF94A3B8);
    }),
  );
}