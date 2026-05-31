/// Windows Notepad-inspired theme for Visual Flutter Studio.
/// 
/// Designed to be minimal, lightweight, and distraction-free.
/// Uses a clean white/gray palette reminiscent of classic text editors.
/// 
/// EXTENSION POINT: Add dark mode variant or custom accent colors here.
import 'package:flutter/material.dart';

class NotepadTheme {
  NotepadTheme._();

  // Primary Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color canvasBackground = Color(0xFFE8E8E8);
  static const Color sidebarBackground = Color(0xFFF0F0F0);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textMuted = Color(0xFF999999);
  static const Color textInverse = Color(0xFFFFFFFF);

  // Border Colors
  static const Color border = Color(0xFFD4D4D4);
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFFAAAAAA);

  // Accent Colors
  static const Color accent = Color(0xFF0078D4);
  static const Color accentHover = Color(0xFF106EBE);
  static const Color accentLight = Color(0xFFE5F1FB);

  // Selection Colors
  static const Color selection = Color(0xFF0078D4);
  static const Color selectionLight = Color(0xFFE5F1FB);

  // Status Colors
  static const Color success = Color(0xFF107C10);
  static const Color warning = Color(0xFFFFA500);
  static const Color error = Color(0xFFD83B01);

  // Grid Colors
  static const Color gridLine = Color(0xFFD0D0D0);
  static const Color gridDot = Color(0xFFBFBFBF);

  // Node Colors
  static const Color nodeBorder = Color(0xFF0078D4);
  static const Color nodeBorderSelected = Color(0xFF0078D4);
  static const Color nodeResizeHandle = Color(0xFF0078D4);
  static const Color nodeSnapGuide = Color(0xFFFF6B6B);

  // Typography
  static const String fontFamily = 'Segoe UI';

  static TextTheme get textTheme {
    return const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w300, color: textPrimary),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: textPrimary),
      headlineLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: textPrimary),
      headlineMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: textPrimary),
      titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textPrimary),
      titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: textPrimary),
      bodyLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: textPrimary),
      bodyMedium: TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: textSecondary),
      labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: textSecondary),
      labelMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: textMuted),
    );
  }

  // Component Themes
  static AppBarTheme get appBarTheme {
    return AppBarTheme(
      backgroundColor: surface,
      foregroundColor: textPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      iconTheme: const IconThemeData(color: textPrimary, size: 20),
    );
  }

  static InputDecorationTheme get inputDecorationTheme {
    return InputDecorationTheme(
      filled: true,
      fillColor: surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: accent, width: 1.5),
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(color: textMuted),
    );
  }

  static CardTheme get cardTheme {
    return CardTheme(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: borderLight),
      ),
      margin: EdgeInsets.zero,
    );
  }

  static DividerThemeData get dividerTheme {
    return const DividerThemeData(
      color: borderLight,
      thickness: 1,
      space: 1,
    );
  }

  static TabBarTheme get tabBarTheme {
    return TabBarTheme(
      labelColor: accent,
      unselectedLabelColor: textSecondary,
      labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      unselectedLabelStyle: textTheme.labelLarge,
      indicator: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: accent, width: 2),
        ),
      ),
    );
  }

  // Complete ThemeData
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.light,
        surface: surface,
        background: background,
        primary: accent,
        onPrimary: textInverse,
        secondary: accentLight,
        onSecondary: accent,
        error: error,
        outline: border,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: appBarTheme,
      inputDecorationTheme: inputDecorationTheme,
      cardTheme: cardTheme,
      dividerTheme: dividerTheme,
      tabBarTheme: tabBarTheme,
      textTheme: textTheme,
      fontFamily: fontFamily,
      visualDensity: VisualDensity.compact,
    );
  }
}
