import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/workspace/presentation/workspace_screen.dart';

/// Visual Flutter Studio - A visual Flutter development environment.
/// 
/// This application allows users to build Flutter applications visually
/// instead of manually writing Flutter widget code.
/// 
/// Architecture:
/// - Design Model is the single source of truth (JSON-based)
/// - Flutter code is generated from the Design Model
/// - AI modifies the Design Model, not code directly
/// - Feature-first folder structure with Riverpod state management
/// 
/// FUTURE MODULES (Placeholders ready):
/// - AI Assistant (lib/features/ai_assistant/)
/// - Code Generator (lib/features/code_generator/)
/// - Export System (lib/features/export_system/)
/// - Community Components (future)
/// - Animation Engine (future)
/// - Team Collaboration (future)
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: VisualFlutterStudioApp()));
}

class VisualFlutterStudioApp extends StatelessWidget {
  const VisualFlutterStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Visual Flutter Studio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.current,
      home: const WorkspaceScreen(),
    );
  }
}
