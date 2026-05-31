/// Top menu bar for Visual Flutter Studio.
/// 
/// Provides File, Edit, Add, View, and AI menus.
/// Designed to be minimal like classic Windows Notepad.
/// 
/// EXTENSION POINT: Add keyboard shortcuts, recent files, or custom menus.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../providers/project_provider.dart';
import '../../../providers/history_provider.dart';
import '../../../services/service_locator.dart';
import '../../../features/workspace/state/workspace_provider.dart';
import 'new_project_dialog.dart';

class EditorMenuBar extends ConsumerWidget {
  const EditorMenuBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasProject = ref.watch(hasProjectProvider);
    final canUndo = ref.watch(canUndoProvider);
    final canRedo = ref.watch(canRedoProvider);

    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          _buildMenuItem(
            context,
            'File',
            [
              _MenuAction('New Project', () => _showNewProjectDialog(context)),
              _MenuAction('Open Project', () => _openProject(context, ref)),
              _MenuAction('Save Project', () => _saveProject(context, ref), enabled: hasProject),
              _MenuAction('Save As...', () => _saveAsProject(context, ref), enabled: hasProject),
              null, // separator
              _MenuAction('Project Settings', () => _showProjectSettings(context, ref), enabled: hasProject),
              null, // separator
              _MenuAction('Close Project', () => _closeProject(context, ref), enabled: hasProject),
            ],
          ),
          _buildMenuItem(
            context,
            'Edit',
            [
              _MenuAction('Undo', () => _undo(ref), enabled: canUndo),
              _MenuAction('Redo', () => _redo(ref), enabled: canRedo),
              null, // separator
              _MenuAction('Delete', () => _deleteSelected(ref), enabled: hasProject),
              _MenuAction('Duplicate', () => _duplicateSelected(ref), enabled: hasProject),
            ],
          ),
          _buildMenuItem(
            context,
            'Add',
            [
              _MenuAction('New Screen', () => _addScreen(context, ref), enabled: hasProject),
            ],
          ),
          _buildMenuItem(
            context,
            'View',
            [
              _MenuAction('Canvas', () => _switchToCanvas(ref)),
              _MenuAction('Code', () => _switchToCode(ref)),
              _MenuAction('Preview', () => _switchToPreview(ref)),
            ],
          ),
          _buildMenuItem(
            context,
            'AI',
            [
              _MenuAction('Open AI Panel', () => _toggleAIPanel(ref)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String label, List<_MenuAction?> actions) {
    return _MenuButton(
      label: label,
      actions: actions,
    );
  }

  void _showNewProjectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const NewProjectDialog(),
    );
  }

  Future<void> _openProject(BuildContext context, WidgetRef ref) async {
    final path = await ServiceLocator.instance.filePickerService.pickProjectFile();
    if (path == null) return;

    final model = await ServiceLocator.instance.storageService.loadProject(path);
    if (model?.project != null) {
      ref.read(designModelProvider.notifier).loadProject(model!.project!);
    }
  }

  Future<void> _saveProject(BuildContext context, WidgetRef ref) async {
    await ref.read(designModelProvider.notifier).saveProject();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Project saved'), duration: Duration(seconds: 1)),
      );
    }
  }

  Future<void> _saveAsProject(BuildContext context, WidgetRef ref) async {
    final project = ref.read(projectProvider);
    if (project == null) return;

    final path = await ServiceLocator.instance.filePickerService.pickSaveLocation(project.name);
    if (path == null) return;

    await ref.read(designModelProvider.notifier).saveProject(filePath: path);
  }

  void _closeProject(BuildContext context, WidgetRef ref) {
    ref.read(designModelProvider.notifier).closeProject();
  }

  void _undo(WidgetRef ref) {
    // Implementation connects to history provider
  }

  void _redo(WidgetRef ref) {
    // Implementation connects to history provider
  }

  void _deleteSelected(WidgetRef ref) {
    // Implementation connects to selection provider
  }

  void _duplicateSelected(WidgetRef ref) {
    // Implementation connects to selection provider
  }

  void _addScreen(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => _NewScreenDialog(
        onCreate: (name) {
          ref.read(designModelProvider.notifier).addScreen(name);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showProjectSettings(BuildContext context, WidgetRef ref) {
    // Future implementation
  }

  void _switchToCanvas(WidgetRef ref) {
    ref.read(workspaceProvider.notifier).switchToCanvas();
  }

  void _switchToCode(WidgetRef ref) {
    ref.read(workspaceProvider.notifier).switchToCode();
  }

  void _switchToPreview(WidgetRef ref) {
    ref.read(workspaceProvider.notifier).switchToPreview();
  }

  void _toggleAIPanel(WidgetRef ref) {
    ref.read(workspaceProvider.notifier).toggleRightPanel();
  }
}

class _MenuButton extends StatefulWidget {
  final String label;
  final List<_MenuAction?> actions;

  const _MenuButton({required this.label, required this.actions});

  @override
  State<_MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<_MenuButton> {
  bool _isHovered = false;
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => _showMenu(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: _isHovered || _isOpen ? AppTheme.selectionLight : Colors.transparent,
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.textPrimary,
              fontWeight: _isOpen ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  void _showMenu(BuildContext context) {
    setState(() => _isOpen = true);

    final RenderBox button = context.findRenderObject() as RenderBox;
    final Offset position = button.localToGlobal(Offset.zero);

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy + button.size.height,
        position.dx + button.size.width,
        position.dy + button.size.height + 200,
      ),
      items: widget.actions.map((action) {
        if (action == null) {
          return const PopupMenuItem(height: 8, child: Divider(height: 1));
        }
        return PopupMenuItem(
          height: 32,
          enabled: action.enabled,
          onTap: action.onTap,
          child: Text(
            action.label,
            style: TextStyle(
              fontSize: 13,
              color: action.enabled ? AppTheme.textPrimary : AppTheme.textMuted,
            ),
          ),
        );
      }).toList(),
    ).then((_) => setState(() => _isOpen = false));
  }
}

class _MenuAction {
  final String label;
  final VoidCallback onTap;
  final bool enabled;

  _MenuAction(this.label, this.onTap, {this.enabled = true});
}

class _NewScreenDialog extends StatelessWidget {
  final ValueChanged<String> onCreate;

  const _NewScreenDialog({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: 'New Screen');

    return AlertDialog(
      title: const Text('New Screen'),
      content: TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(
          labelText: 'Screen Name',
          hintText: 'e.g., Profile, Settings',
        ),
        onSubmitted: (value) {
          if (value.isNotEmpty) onCreate(value);
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (controller.text.isNotEmpty) onCreate(controller.text);
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
