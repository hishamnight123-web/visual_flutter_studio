/// Aggregate design model that wraps the entire project state.
/// 
/// This class serves as the central contract for all features.
/// AI modules, code generators, and export systems must only
/// communicate through this model.
/// 
/// EXTENSION POINT: Add project metadata, version control info, or
/// collaboration state here.
import 'project_model.dart';

/// The Design Model is the single source of truth for the entire application.
/// 
/// All visual state, widget properties, screen layouts, and project settings
/// are stored within this hierarchy. Generated Flutter code is always derived
/// from this model, never the other way around.
/// 
/// Hierarchy:
/// DesignModel
///   └── ProjectModel
///         └── ScreenModel[]
///               └── WidgetNode[]
class DesignModel {
  /// The active project being edited
  final ProjectModel? project;

  /// Whether the model has unsaved changes
  final bool isDirty;

  /// Current model version for migration support
  final int version;

  const DesignModel({
    this.project,
    this.isDirty = false,
    this.version = 1,
  });

  /// Create an empty design model
  factory DesignModel.empty() => const DesignModel();

  /// Create a design model with a new project
  factory DesignModel.withProject(ProjectModel project) {
    return DesignModel(project: project, isDirty: true);
  }

  /// Create a copy with modified fields
  DesignModel copyWith({
    ProjectModel? project,
    bool? isDirty,
    int? version,
  }) {
    return DesignModel(
      project: project ?? this.project,
      isDirty: isDirty ?? this.isDirty,
      version: version ?? this.version,
    );
  }

  /// Update the project and mark as dirty
  DesignModel updateProject(ProjectModel project) {
    return copyWith(project: project, isDirty: true);
  }

  /// Clear dirty flag (after save)
  DesignModel markSaved() {
    return copyWith(isDirty: false);
  }

  /// Check if a project is loaded
  bool get hasProject => project != null;

  /// Get the active screen from the current project
  String? get activeScreenId => project?.activeScreenId;

  /// Convert to JSON for persistence
  Map<String, dynamic>? toJson() {
    if (project == null) return null;
    return {
      'version': version,
      'project': project!.toJson(),
    };
  }

  /// Create from JSON
  factory DesignModel.fromJson(Map<String, dynamic> json) {
    return DesignModel(
      project: ProjectModel.fromJson(json['project'] as Map<String, dynamic>),
      isDirty: false,
      version: json['version'] as int? ?? 1,
    );
  }

  @override
  String toString() => 'DesignModel(project: ${project?.name ?? "none"}, dirty: $isDirty)';
}
