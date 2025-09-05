import 'package:flutter/material.dart';
import 'package:inventory_app/core/design/design_tokens.dart';
import 'package:inventory_app/core/design/component_styles.dart';
import 'package:inventory_app/core/design/typography.dart';

/// Modern enterprise light theme
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  
  // ========== COLOR SCHEME ==========
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF3B82F6),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDBEAFE),
    onPrimaryContainer: Color(0xFF1E3A8A),
    
    secondary: Color(0xFF64748B),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFF1F5F9),
    onSecondaryContainer: Color(0xFF334155),
    
    tertiary: Color(0xFF10B981),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFD1FAE5),
    onTertiaryContainer: Color(0xFF064E3B),
    
    error: Color(0xFFEF4444),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF7F1D1D),
    
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0F172A),
    surfaceContainerHighest: Color(0xFFF8FAFC),
    onSurfaceVariant: Color(0xFF64748B),
    
    outline: Color(0xFFE2E8F0),
    outlineVariant: Color(0xFFF1F5F9),
    
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF1E293B),
    onInverseSurface: Color(0xFFF8FAFC),
    inversePrimary: Color(0xFF93C5FD),
    
    surfaceTint: Color(0xFF3B82F6),
  ),
  
  // ========== SCAFFOLD ==========
  scaffoldBackgroundColor: const Color(0xFFFAFAFA),
  
  // ========== TYPOGRAPHY ==========
  textTheme: LightTextTheme.textTheme,
  
  // ========== COMPONENT THEMES ==========
  appBarTheme: ComponentStyles.appBarTheme.copyWith(
    backgroundColor: const Color(0xFFFFFFFF),
    foregroundColor: const Color(0xFF0F172A),
    surfaceTintColor: const Color(0xFF3B82F6),
  ),
  
  cardTheme: ComponentStyles.cardTheme.copyWith(
    color: const Color(0xFFFFFFFF),
    shadowColor: const Color(0xFF000000).withValues(alpha: 0.1),
  ),
  
  elevatedButtonTheme: ComponentStyles.elevatedButtonTheme,
  filledButtonTheme: ComponentStyles.filledButtonTheme,
  outlinedButtonTheme: ComponentStyles.outlinedButtonTheme,
  textButtonTheme: ComponentStyles.textButtonTheme,
  
  inputDecorationTheme: ComponentStyles.inputDecorationTheme,
  
  bottomNavigationBarTheme: ComponentStyles.bottomNavigationBarTheme.copyWith(
    backgroundColor: const Color(0xFFFFFFFF),
    selectedItemColor: const Color(0xFF3B82F6),
    unselectedItemColor: const Color(0xFF64748B),
  ),
  
  tabBarTheme: ComponentStyles.tabBarTheme.copyWith(
    labelColor: const Color(0xFF3B82F6),
    unselectedLabelColor: const Color(0xFF64748B),
    indicator: const UnderlineTabIndicator(
      borderSide: BorderSide(
        color: Color(0xFF3B82F6),
        width: 2.0,
      ),
    ),
  ),
  
  chipTheme: ComponentStyles.chipTheme,
  dividerTheme: ComponentStyles.dividerTheme,
  listTileTheme: ComponentStyles.listTileTheme,
  floatingActionButtonTheme: ComponentStyles.floatingActionButtonTheme,
  dialogTheme: ComponentStyles.dialogTheme,
  snackBarTheme: ComponentStyles.snackBarTheme,
  progressIndicatorTheme: ComponentStyles.progressIndicatorTheme,
  switchTheme: ComponentStyles.switchTheme,
  checkboxTheme: ComponentStyles.checkboxTheme,
  radioTheme: ComponentStyles.radioTheme,
  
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
