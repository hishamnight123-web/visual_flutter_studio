/// Represents the top-level project containing all screens and configuration.
/// 
/// This is the root of the Design Model tree. The entire application state
/// is encapsulated within a ProjectModel instance.
/// 
/// EXTENSION POINT: Add project-wide settings, themes, fonts, or assets here.
import '../../core/utils/id_generator.dart';
import 'screen_model.dart';

enum ProjectType {
  mobileApplication,
  website,
  webApplication,
}

enum TargetPlatform {
  android,
  web,
  desktop,
  multiple,
}

class ProjectModel {
  /// Unique project identifier
  final String id;

  /// Project name
  final String name;

  /// Type of project being built
  final ProjectType type;

  /// Target platform(s)
  final TargetPlatform targetPlatform;

  /// All screens in the project
  final Map<String, ScreenModel> screens;

  /// ID of the currently active screen
  final String? activeScreenId;

  /// Project creation timestamp
  final DateTime createdAt;

  /// Last modification timestamp
  final DateTime modifiedAt;

  const ProjectModel({
    required this.id,
    required this.name,
    required this.type,
    required this.targetPlatform,
    this.screens = const {},
    this.activeScreenId,
    required this.createdAt,
    required this.modifiedAt,
  });

  /// Create a new project with default settings
  factory ProjectModel.create({
    required String name,
    ProjectType type = ProjectType.mobileApplication,
    TargetPlatform targetPlatform = TargetPlatform.multiple,
  }) {
    final projectId = IdGenerator.generateProjectId();
    final homeScreen = ScreenModel.create(name: 'Home');

    return ProjectModel(
      id: projectId,
      name: name,
      type: type,
      targetPlatform: targetPlatform,
      screens: {homeScreen.id: homeScreen},
      activeScreenId: homeScreen.id,
      createdAt: DateTime.now(),
      modifiedAt: DateTime.now(),
    );
  }

  /// Create a copy with modified fields
  ProjectModel copyWith({
    String? id,
    String? name,
    ProjectType? type,
    TargetPlatform? targetPlatform,
    Map<String, ScreenModel>? screens,
    String? activeScreenId,
    DateTime? createdAt,
    DateTime? modifiedAt,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      targetPlatform: targetPlatform ?? this.targetPlatform,
      screens: screens ?? this.screens,
      activeScreenId: activeScreenId ?? this.activeScreenId,
      createdAt: createdAt ?? this.createdAt,
      modifiedAt: modifiedAt ?? this.modifiedAt,
    );
  }

  /// Add a screen to the project
  ProjectModel addScreen(ScreenModel screen) {
    final newScreens = Map<String, ScreenModel>.from(screens);
    newScreens[screen.id] = screen;
    return copyWith(
      screens: newScreens,
      activeScreenId: activeScreenId ?? screen.id,
      modifiedAt: DateTime.now(),
    );
  }

  /// Remove a screen from the project
  ProjectModel removeScreen(String screenId) {
    final newScreens = Map<String, ScreenModel>.from(screens);
    newScreens.remove(screenId);

    String? newActiveId = activeScreenId;
    if (activeScreenId == screenId) {
      newActiveId = newScreens.isNotEmpty ? newScreens.keys.first : null;
    }

    return copyWith(
      screens: newScreens,
      activeScreenId: newActiveId,
      modifiedAt: DateTime.now(),
    );
  }

  /// Update a screen in the project
  ProjectModel updateScreen(ScreenModel screen) {
    final newScreens = Map<String, ScreenModel>.from(screens);
    newScreens[screen.id] = screen;
    return copyWith(
      screens: newScreens,
      modifiedAt: DateTime.now(),
    );
  }

  /// Set the active screen
  ProjectModel setActiveScreen(String screenId) {
    if (!screens.containsKey(screenId)) return this;
    return copyWith(activeScreenId: screenId);
  }

  /// Get the active screen
  ScreenModel? get activeScreen =>
      activeScreenId != null ? screens[activeScreenId] : null;

  /// Get screen by ID
  ScreenModel? getScreen(String screenId) => screens[screenId];

  /// Get all screen names
  List<String> get screenNames => screens.values.map((s) => s.name).toList();

  /// Get ordered list of screens
  List<ScreenModel> get screensList => screens.values.toList();

  /// Check if project has unsaved changes (placeholder for future implementation)
  bool get hasUnsavedChanges => true;

  // JSON Serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'targetPlatform': targetPlatform.name,
      'screens': screens.map((key, value) => MapEntry(key, value.toJson())),
      'activeScreenId': activeScreenId,
      'createdAt': createdAt.toIso8601String(),
      'modifiedAt': modifiedAt.toIso8601String(),
    };
  }

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    final screensJson = json['screens'] as Map<String, dynamic>?;
    final screens = screensJson?.map(
          (key, value) => MapEntry(key, ScreenModel.fromJson(value as Map<String, dynamic>)),
        ) ??
        {};

    return ProjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: ProjectType.values.byName(json['type'] as String),
      targetPlatform: TargetPlatform.values.byName(json['targetPlatform'] as String),
      screens: screens,
      activeScreenId: json['activeScreenId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      modifiedAt: DateTime.parse(json['modifiedAt'] as String),
    );
  }

  @override
  String toString() => 'ProjectModel(id: $id, name: $name, screens: ${screens.length})';
}
