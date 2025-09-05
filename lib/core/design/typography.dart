import 'package:flutter/material.dart';
import 'design_tokens.dart';

/// Enterprise typography system
class EnterpriseTypography {
  EnterpriseTypography._();

  // ========== TEXT STYLES ==========
  
  /// Display styles for large headings
  static const TextStyle displayLarge = TextStyle(
    fontSize: DesignTokens.fontSize5xl,
    fontWeight: DesignTokens.fontWeightBold,
    height: DesignTokens.lineHeightTight,
    letterSpacing: -0.02,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: DesignTokens.fontSize4xl,
    fontWeight: DesignTokens.fontWeightBold,
    height: DesignTokens.lineHeightTight,
    letterSpacing: -0.01,
  );

  static const TextStyle displaySmall = TextStyle(
    fontSize: DesignTokens.fontSize3xl,
    fontWeight: DesignTokens.fontWeightBold,
    height: DesignTokens.lineHeightTight,
  );

  /// Headline styles for section headers
  static const TextStyle headlineLarge = TextStyle(
    fontSize: DesignTokens.fontSize2xl,
    fontWeight: DesignTokens.fontWeightSemibold,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: DesignTokens.fontSizeXl,
    fontWeight: DesignTokens.fontWeightSemibold,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontSize: DesignTokens.fontSizeLg,
    fontWeight: DesignTokens.fontWeightSemibold,
    height: DesignTokens.lineHeightTight,
  );

  /// Title styles for card headers and important text
  static const TextStyle titleLarge = TextStyle(
    fontSize: DesignTokens.fontSizeLg,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightNormal,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: DesignTokens.fontSizeBase,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightNormal,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: DesignTokens.fontSizeSm,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightNormal,
  );

  /// Body styles for regular content
  static const TextStyle bodyLarge = TextStyle(
    fontSize: DesignTokens.fontSizeBase,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightNormal,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: DesignTokens.fontSizeSm,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightNormal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightNormal,
  );

  /// Label styles for buttons, chips, and small UI elements
  static const TextStyle labelLarge = TextStyle(
    fontSize: DesignTokens.fontSizeSm,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightTight,
  );

  // ========== SPECIALIZED STYLES ==========
  
  /// Caption styles for metadata and secondary information
  static const TextStyle caption = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightNormal,
  );

  /// Overline styles for section dividers and categories
  static const TextStyle overline = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
    letterSpacing: 0.5,
  );

  /// Code styles for technical content
  static const TextStyle code = TextStyle(
    fontSize: DesignTokens.fontSizeSm,
    fontWeight: DesignTokens.fontWeightNormal,
    height: DesignTokens.lineHeightNormal,
    fontFamily: 'monospace',
  );

  /// Button text styles
  static const TextStyle buttonLarge = TextStyle(
    fontSize: DesignTokens.fontSizeBase,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: DesignTokens.fontSizeSm,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: DesignTokens.fontSizeXs,
    fontWeight: DesignTokens.fontWeightMedium,
    height: DesignTokens.lineHeightTight,
  );
}

/// Text theme for light mode
class LightTextTheme {
  LightTextTheme._();

  static TextTheme get textTheme => TextTheme(
    displayLarge: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.displayLarge),
    displayMedium: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.displayMedium),
    displaySmall: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.displaySmall),
    headlineLarge: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.headlineLarge),
    headlineMedium: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.headlineMedium),
    headlineSmall: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.headlineSmall),
    titleLarge: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.titleLarge),
    titleMedium: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.titleMedium),
    titleSmall: const TextStyle(
      color: Color(0xFF0F172A),
    ).merge(EnterpriseTypography.titleSmall),
    bodyLarge: const TextStyle(
      color: Color(0xFF334155),
    ).merge(EnterpriseTypography.bodyLarge),
    bodyMedium: const TextStyle(
      color: Color(0xFF475569),
    ).merge(EnterpriseTypography.bodyMedium),
    bodySmall: const TextStyle(
      color: Color(0xFF64748B),
    ).merge(EnterpriseTypography.bodySmall),
    labelLarge: const TextStyle(
      color: Color(0xFF334155),
    ).merge(EnterpriseTypography.labelLarge),
    labelMedium: const TextStyle(
      color: Color(0xFF475569),
    ).merge(EnterpriseTypography.labelMedium),
    labelSmall: const TextStyle(
      color: Color(0xFF64748B),
    ).merge(EnterpriseTypography.labelSmall),
  );
}

/// Text theme for dark mode
class DarkTextTheme {
  DarkTextTheme._();

  static TextTheme get textTheme => TextTheme(
    displayLarge: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.displayLarge),
    displayMedium: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.displayMedium),
    displaySmall: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.displaySmall),
    headlineLarge: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.headlineLarge),
    headlineMedium: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.headlineMedium),
    headlineSmall: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.headlineSmall),
    titleLarge: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.titleLarge),
    titleMedium: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.titleMedium),
    titleSmall: const TextStyle(
      color: Color(0xFFF8FAFC),
    ).merge(EnterpriseTypography.titleSmall),
    bodyLarge: const TextStyle(
      color: Color(0xFFCBD5E1),
    ).merge(EnterpriseTypography.bodyLarge),
    bodyMedium: const TextStyle(
      color: Color(0xFF94A3B8),
    ).merge(EnterpriseTypography.bodyMedium),
    bodySmall: const TextStyle(
      color: Color(0xFF64748B),
    ).merge(EnterpriseTypography.bodySmall),
    labelLarge: const TextStyle(
      color: Color(0xFFCBD5E1),
    ).merge(EnterpriseTypography.labelLarge),
    labelMedium: const TextStyle(
      color: Color(0xFF94A3B8),
    ).merge(EnterpriseTypography.labelMedium),
    labelSmall: const TextStyle(
      color: Color(0xFF64748B),
    ).merge(EnterpriseTypography.labelSmall),
  );
}