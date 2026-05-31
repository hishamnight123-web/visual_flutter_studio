/// Riverpod provider for project state management.
/// 
/// Manages the active DesignModel and provides methods to mutate it.
/// All project-wide state changes flow through this provider.
/// 
/// EXTENSION POINT: Add undo/redo integration, auto-save, or collaboration features.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data_models/design_model.dart';
import '../data_models/project_model.dart';
import '../data_models/screen_model.dart';
import '../data_models/widget_node.dart';
import '../services/service_locator.dart';

/// Provider for the current DesignModel
final designModelProvider = StateNotifierProvider<DesignModelNotifier, DesignModel>((ref) {
  return DesignModelNotifier();
});

/// Provider to check if a project is loaded
final hasProjectProvider = Provider<bool>((ref) {
  return ref.watch(designModelProvider).hasProject;
});

/// Provider for the active project
final projectProvider = Provider<ProjectModel?>((ref) {
  return ref.watch(designModelProvider).project;
});

/// Provider for the active screen
final activeScreenProvider = Provider<ScreenModel?>((ref) {
  final project = ref.watch(projectProvider);
  return project?.activeScreen;
});

/// Provider for all screens in the project
final screensProvider = Provider<List<ScreenModel>>((ref) {
  final project = ref.watch(projectProvider);
  return project?.screensList ?? [];
});

/// Provider for the currently active screen ID
final activeScreenIdProvider = Provider<String?>((ref) {
  return ref.watch(designModelProvider).activeScreenId;
});

/// State notifier for DesignModel mutations
class DesignModelNotifier extends StateNotifier<DesignModel> {
  DesignModelNotifier() : super(DesignModel.empty());

  // ─── Project Lifecycle ───

  /// Create a new project
  void createProject({
    required String name,
    ProjectType type = ProjectType.mobileApplication,
    TargetPlatform targetPlatform = TargetPlatform.multiple,
  }) {
    final project = ProjectModel.create(
      name: name,
      type: type,
      targetPlatform: targetPlatform,
    );
    state = DesignModel.withProject(project);
  }

  /// Load an existing project
  void loadProject(ProjectModel project) {
    state = DesignModel.withProject(project);
  }

  /// Save the current project
  Future<void> saveProject({String? filePath}) async {
    if (!state.hasProject) return;
    await ServiceLocator.instance.storageService.saveProject(state, filePath: filePath);
    state = state.markSaved();
  }

  /// Close the current project
  void closeProject() {
    state = DesignModel.empty();
  }

  // ─── Screen Management ───

  /// Add a new screen
  void addScreen(String name) {
    if (!state.hasProject) return;
    final screen = ScreenModel.create(name: name);
    final updatedProject = state.project!.addScreen(screen);
    state = state.updateProject(updatedProject);
  }

  /// Remove a screen
  void removeScreen(String screenId) {
    if (!state.hasProject) return;
    final updatedProject = state.project!.removeScreen(screenId);
    state = state.updateProject(updatedProject);
  }

  /// Rename a screen
  void renameScreen(String screenId, String newName) {
    if (!state.hasProject) return;
    final screen = state.project!.getScreen(screenId);
    if (screen == null) return;
    final updatedScreen = screen.copyWith(name: newName);
    final updatedProject = state.project!.updateScreen(updatedScreen);
    state = state.updateProject(updatedProject);
  }

  /// Switch to a different screen
  void setActiveScreen(String screenId) {
    if (!state.hasProject) return;
    final updatedProject = state.project!.setActiveScreen(screenId);
    state = state.updateProject(updatedProject);
  }

  // ─── Node Management ───

  /// Add a widget node to the active screen
  void addNode(WidgetNode node, {String? parentId}) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;

    WidgetNode finalNode = node;
    if (parentId != null) {
      finalNode = node.copyWith(parentId: parentId);
      final parent = screen.getNode(parentId);
      if (parent != null && parent.type.canHaveChildren) {
        final updatedParent = parent.addChild(node.id);
        var updatedScreen = screen.updateNode(updatedParent);
        updatedScreen = updatedScreen.addNode(finalNode);
        _updateScreen(updatedScreen);
        return;
      }
    }

    final updatedScreen = screen.addNode(finalNode);
    _updateScreen(updatedScreen);
  }

  /// Remove a widget node
  void removeNode(String nodeId) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final updatedScreen = screen.removeNode(nodeId);
    _updateScreen(updatedScreen);
  }

  /// Update a widget node
  void updateNode(WidgetNode node) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final updatedScreen = screen.updateNode(node);
    _updateScreen(updatedScreen);
  }

  /// Move a node to a new position
  void moveNode(String nodeId, Offset newPosition) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final node = screen.getNode(nodeId);
    if (node == null) return;
    final updatedNode = node.copyWith(position: newPosition);
    final updatedScreen = screen.updateNode(updatedNode);
    _updateScreen(updatedScreen);
  }

  /// Resize a node
  void resizeNode(String nodeId, Size newSize) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final node = screen.getNode(nodeId);
    if (node == null) return;
    final updatedNode = node.copyWith(size: newSize);
    final updatedScreen = screen.updateNode(updatedNode);
    _updateScreen(updatedScreen);
  }

  /// Update a node's property
  void updateNodeProperty(String nodeId, String key, dynamic value) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final node = screen.getNode(nodeId);
    if (node == null) return;
    final updatedNode = node.updateProperty(key, value);
    final updatedScreen = screen.updateNode(updatedNode);
    _updateScreen(updatedScreen);
  }

  /// Update multiple node properties
  void updateNodeProperties(String nodeId, Map<String, dynamic> properties) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final node = screen.getNode(nodeId);
    if (node == null) return;
    final updatedNode = node.updateProperties(properties);
    final updatedScreen = screen.updateNode(updatedNode);
    _updateScreen(updatedScreen);
  }

  /// Duplicate a node
  void duplicateNode(String nodeId) {
    final screen = state.project?.activeScreen;
    if (screen == null) return;
    final node = screen.getNode(nodeId);
    if (node == null) return;

    final newNode = WidgetNode.create(
      type: node.type,
      position: Offset(node.position.dx + 20, node.position.dy + 20),
      size: node.size,
      properties: Map<String, dynamic>.from(node.properties),
    );

    final updatedScreen = screen.addNode(newNode);
    _updateScreen(updatedScreen);
  }

  // ─── Private Helpers ───

  void _updateScreen(ScreenModel screen) {
    if (!state.hasProject) return;
    final updatedProject = state.project!.updateScreen(screen);
    state = state.updateProject(updatedProject);
  }
}
