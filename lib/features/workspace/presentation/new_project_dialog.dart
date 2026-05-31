/// Dialog for creating a new project.
/// 
/// Collects project name, type, and target platform.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data_models/project_model.dart';
import '../../../providers/project_provider.dart';

class NewProjectDialog extends ConsumerStatefulWidget {
  const NewProjectDialog({super.key});

  @override
  ConsumerState<NewProjectDialog> createState() => _NewProjectDialogState();
}

class _NewProjectDialogState extends ConsumerState<NewProjectDialog> {
  final _nameController = TextEditingController(text: 'My Flutter App');
  ProjectType _projectType = ProjectType.mobileApplication;
  TargetPlatform _targetPlatform = TargetPlatform.multiple;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New Project'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Project Name',
                hintText: 'Enter project name',
              ),
            ),
            const SizedBox(height: 16),
            const Text('Project Type', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _buildTypeSelector(),
            const SizedBox(height: 16),
            const Text('Target Platform', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _buildPlatformSelector(),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: _createProject,
          child: const Text('Create'),
        ),
      ],
    );
  }

  Widget _buildTypeSelector() {
    return SegmentedButton<ProjectType>(
      segments: const [
        ButtonSegment(
          value: ProjectType.mobileApplication,
          label: Text('Mobile'),
          icon: Icon(Icons.phone_android, size: 16),
        ),
        ButtonSegment(
          value: ProjectType.website,
          label: Text('Website'),
          icon: Icon(Icons.language, size: 16),
        ),
        ButtonSegment(
          value: ProjectType.webApplication,
          label: Text('Web App'),
          icon: Icon(Icons.web, size: 16),
        ),
      ],
      selected: {_projectType},
      onSelectionChanged: (set) {
        if (set.isNotEmpty) {
          setState(() => _projectType = set.first);
        }
      },
    );
  }

  Widget _buildPlatformSelector() {
    return SegmentedButton<TargetPlatform>(
      segments: const [
        ButtonSegment(
          value: TargetPlatform.android,
          label: Text('Android'),
        ),
        ButtonSegment(
          value: TargetPlatform.web,
          label: Text('Web'),
        ),
        ButtonSegment(
          value: TargetPlatform.desktop,
          label: Text('Desktop'),
        ),
        ButtonSegment(
          value: TargetPlatform.multiple,
          label: Text('All'),
        ),
      ],
      selected: {_targetPlatform},
      onSelectionChanged: (set) {
        if (set.isNotEmpty) {
          setState(() => _targetPlatform = set.first);
        }
      },
    );
  }

  void _createProject() {
    if (_nameController.text.isEmpty) return;

    ref.read(designModelProvider.notifier).createProject(
      name: _nameController.text,
      type: _projectType,
      targetPlatform: _targetPlatform,
    );

    Navigator.pop(context);
  }
}
