/// Main workspace screen layout.
/// 
/// Composes the three-panel layout: Left Sidebar (Widget Library),
/// Center (Canvas), and Right Sidebar (Properties/AI).
/// 
/// EXTENSION POINT: Add floating panels, tool windows, or status bar.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../providers/project_provider.dart';
import '../../../providers/selection_provider.dart';
import '../../canvas/presentation/canvas_area.dart';
import '../../widget_library/presentation/widget_library_panel.dart';
import '../../properties/presentation/properties_panel.dart';
import '../../ai_assistant/presentation/ai_panel.dart';
import '../../code_generator/presentation/code_view_screen.dart';
import 'menu_bar.dart';
import 'sidebar_resizer.dart';
import '../state/workspace_provider.dart';

class WorkspaceScreen extends ConsumerWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspace = ref.watch(workspaceProvider);
    final hasProject = ref.watch(hasProjectProvider);

    if (!hasProject) {
      return const _EmptyWorkspace();
    }

    return Scaffold(
      body: Column(
        children: [
          const EditorMenuBar(),
          Expanded(
            child: Row(
              children: [
                // Left Sidebar
                if (workspace.leftSidebarVisible)
                  SizedBox(
                    width: workspace.leftSidebarWidth,
                    child: const WidgetLibraryPanel(),
                  ),
                if (workspace.leftSidebarVisible)
                  SidebarResizer(
                    initialWidth: workspace.leftSidebarWidth,
                    minWidth: 180,
                    maxWidth: 500,
                    onWidthChanged: (w) => ref.read(workspaceProvider.notifier).setLeftSidebarWidth(w),
                  ),
                // Center Canvas
                Expanded(
                  child: _buildCenterPanel(ref, workspace.viewMode),
                ),
                // Right Sidebar
                if (workspace.rightSidebarVisible)
                  SidebarResizer(
                    initialWidth: workspace.rightSidebarWidth,
                    minWidth: 180,
                    maxWidth: 500,
                    isLeft: false,
                    onWidthChanged: (w) => ref.read(workspaceProvider.notifier).setRightSidebarWidth(w),
                  ),
                if (workspace.rightSidebarVisible)
                  SizedBox(
                    width: workspace.rightSidebarWidth,
                    child: workspace.rightPanelIsProperties
                        ? const PropertiesPanel()
                        : const AIPanel(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterPanel(WidgetRef ref, ViewMode mode) {
    switch (mode) {
      case ViewMode.canvas:
        return const CanvasArea();
      case ViewMode.code:
        return const CodeViewScreen();
      case ViewMode.preview:
        return const _PreviewPlaceholder();
    }
  }
}

class _EmptyWorkspace extends StatelessWidget {
  const _EmptyWorkspace();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.design_services_outlined,
              size: 64,
              color: AppTheme.textMuted,
            ),
            const SizedBox(height: 24),
            Text(
              'Visual Flutter Studio',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create a new project to get started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textMuted,
              ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const NewProjectDialog(),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('New Project'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewPlaceholder extends StatelessWidget {
  const _PreviewPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.canvasBackground,
      child: const Center(
        child: Text('Preview Mode - Coming Soon'),
      ),
    );
  }
}
