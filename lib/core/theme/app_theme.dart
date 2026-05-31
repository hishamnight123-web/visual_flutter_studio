/// Central theme configuration for Visual Flutter Studio.
/// 
/// Provides access to the active theme and handles theme switching.
/// Currently supports the Notepad-inspired light theme.
/// 
/// EXTENSION POINT: Add dark mode, high contrast, or custom themes here.
import 'package:flutter/material.dart';
import 'notepad_theme.dart';

class AppTheme {
  AppTheme._();

  /// Current active theme
  static ThemeData get current => NotepadTheme.lightTheme;

  /// Notepad-inspired light theme
  static ThemeData get notepad => NotepadTheme.lightTheme;

  // Quick access to common theme values
  static Color get background => NotepadTheme.background;
  static Color get surface => NotepadTheme.surface;
  static Color get canvasBackground => NotepadTheme.canvasBackground;
  static Color get sidebarBackground => NotepadTheme.sidebarBackground;
  static Color get textPrimary => NotepadTheme.textPrimary;
  static Color get textSecondary => NotepadTheme.textSecondary;
  static Color get textMuted => NotepadTheme.textMuted;
  static Color get border => NotepadTheme.border;
  static Color get borderLight => NotepadTheme.borderLight;
  static Color get borderDark => NotepadTheme.borderDark;
  static Color get accent => NotepadTheme.accent;
  static Color get selection => NotepadTheme.selection;
  static Color get selectionLight => NotepadTheme.selectionLight;
  static Color get gridLine => NotepadTheme.gridLine;
  static Color get gridDot => NotepadTheme.gridDot;
  static Color get nodeBorder => NotepadTheme.nodeBorder;
  static Color get nodeBorderSelected => NotepadTheme.nodeBorderSelected;
  static Color get nodeResizeHandle => NotepadTheme.nodeResizeHandle;
  static Color get nodeSnapGuide => NotepadTheme.nodeSnapGuide;
}
