import 'package:flutter/material.dart';
import 'package:inventory_app/core/design/design_tokens.dart';
import 'package:inventory_app/core/design/component_styles.dart';
import 'package:inventory_app/core/design/typography.dart';

/// Modern enterprise dark theme
final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  
  // ========== COLOR SCHEME ==========
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF60A5FA),
    onPrimary: Color(0xFF1E3A8A),
    primaryContainer: Color(0xFF1E40AF),
    onPrimaryContainer: Color(0xFFDBEAFE),
    
    secondary: Color(0xFF94A3B8),
    onSecondary: Color(0xFF334155),
    secondaryContainer: Color(0xFF475569),
    onSecondaryContainer: Color(0xFFF1F5F9),
    
    tertiary: Color(0xFF34D399),
    onTertiary: Color(0xFF064E3B),
    tertiaryContainer: Color(0xFF047857),
    onTertiaryContainer: Color(0xFFD1FAE5),
    
    error: Color(0xFFF87171),
    onError: Color(0xFF7F1D1D),
    errorContainer: Color(0xFFB91C1C),
    onErrorContainer: Color(0xFFFEE2E2),
    
    surface: Color(0xFF0F172A),
    onSurface: Color(0xFFF8FAFC),
    surfaceContainerHighest: Color(0xFF1E293B),
    onSurfaceVariant: Color(0xFFCBD5E1),
    
    outline: Color(0xFF334155),
    outlineVariant: Color(0xFF1E293B),
    
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFF8FAFC),
    onInverseSurface: Color(0xFF1E293B),
    inversePrimary: Color(0xFF1D4ED8),
    
    surfaceTint: Color(0xFF60A5FA),
  ),
  
  // ========== SCAFFOLD ==========
  scaffoldBackgroundColor: const Color(0xFF0A0E1A),
  
  // ========== TYPOGRAPHY ==========
  textTheme: DarkTextTheme.textTheme,
  
  // ========== COMPONENT THEMES ==========
  appBarTheme: ComponentStyles.appBarTheme.copyWith(
    backgroundColor: const Color(0xFF0F172A),
    foregroundColor: const Color(0xFFF8FAFC),
    surfaceTintColor: const Color(0xFF60A5FA),
  ),
  
  cardTheme: ComponentStyles.cardTheme.copyWith(
    color: const Color(0xFF1E293B),
    shadowColor: const Color(0xFF000000).withValues(alpha: 0.3),
  ),
  
  elevatedButtonTheme: ComponentStyles.elevatedButtonTheme,
  filledButtonTheme: ComponentStyles.filledButtonTheme,
  outlinedButtonTheme: ComponentStyles.outlinedButtonTheme,
  textButtonTheme: ComponentStyles.textButtonTheme,
  
  inputDecorationTheme: ComponentStyles.inputDecorationTheme.copyWith(
    filled: true,
    fillColor: const Color(0xFF1E293B),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFF334155),
        width: 1.0,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFF334155),
        width: 1.0,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFF60A5FA),
        width: 2.0,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFF87171),
        width: 1.0,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      borderSide: const BorderSide(
        color: Color(0xFFF87171),
        width: 2.0,
      ),
    ),
    hintStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      color: Color(0xFF64748B),
    ),
  ),
  
  bottomNavigationBarTheme: ComponentStyles.bottomNavigationBarTheme.copyWith(
    backgroundColor: const Color(0xFF0F172A),
    selectedItemColor: const Color(0xFF60A5FA),
    unselectedItemColor: const Color(0xFF64748B),
  ),
  
  tabBarTheme: ComponentStyles.tabBarTheme.copyWith(
    labelColor: const Color(0xFF60A5FA),
    unselectedLabelColor: const Color(0xFF64748B),
    indicator: const UnderlineTabIndicator(
      borderSide: BorderSide(
        color: Color(0xFF60A5FA),
        width: 2.0,
      ),
    ),
  ),
  
  chipTheme: ComponentStyles.chipTheme.copyWith(
    backgroundColor: const Color(0xFF334155),
    selectedColor: const Color(0xFF60A5FA),
    disabledColor: const Color(0xFF334155),
    labelStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
      color: Color(0xFFF8FAFC),
    ),
  ),
  
  dividerTheme: ComponentStyles.dividerTheme.copyWith(
    color: const Color(0xFF334155),
  ),
  
  listTileTheme: ComponentStyles.listTileTheme,
  floatingActionButtonTheme: ComponentStyles.floatingActionButtonTheme,
  dialogTheme: ComponentStyles.dialogTheme.copyWith(
    backgroundColor: const Color(0xFF1E293B),
    titleTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeLg,
      fontWeight: DesignTokens.fontWeightSemibold,
      color: Color(0xFFF8FAFC),
    ),
    contentTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeBase,
      fontWeight: DesignTokens.fontWeightNormal,
      color: Color(0xFFCBD5E1),
    ),
  ),
  
  snackBarTheme: ComponentStyles.snackBarTheme.copyWith(
    backgroundColor: const Color(0xFF1E293B),
    contentTextStyle: const TextStyle(
      fontSize: DesignTokens.fontSizeSm,
      fontWeight: DesignTokens.fontWeightNormal,
      color: Color(0xFFF8FAFC),
    ),
  ),
  
  progressIndicatorTheme: ComponentStyles.progressIndicatorTheme.copyWith(
    linearTrackColor: const Color(0xFF334155),
    circularTrackColor: const Color(0xFF334155),
  ),
  
  switchTheme: ComponentStyles.switchTheme.copyWith(
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF60A5FA);
      }
      return const Color(0xFF64748B);
    }),
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF60A5FA).withValues(alpha: 0.3);
      }
      return const Color(0xFF334155);
    }),
  ),
  
  checkboxTheme: ComponentStyles.checkboxTheme.copyWith(
    checkColor: WidgetStateProperty.all(const Color(0xFF0F172A)),
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF60A5FA);
      }
      return Colors.transparent;
    }),
  ),
  
  radioTheme: ComponentStyles.radioTheme.copyWith(
    fillColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const Color(0xFF60A5FA);
      }
      return const Color(0xFF64748B);
    }),
  ),
  
  // ========== ANIMATIONS ==========
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
    },
  ),
  
  // ========== VISUAL DENSITY ==========
  visualDensity: VisualDensity.adaptivePlatformDensity,
  
  // ========== SPLASH ==========
  splashFactory: InkRipple.splashFactory,
);
