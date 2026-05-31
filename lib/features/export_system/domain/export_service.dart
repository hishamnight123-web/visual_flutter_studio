/// Abstract interface for export operations.
/// 
/// Defines the contract for exporting projects to various formats.
/// 
/// FUTURE IMPLEMENTATION: Add ZIP generation, build automation, cloud deployment.
import '../../../data_models/project_model.dart';

/// Abstract export service
abstract class ExportService {
  /// Export as Flutter project (directory structure)
  Future<String?> exportFlutterProject(ProjectModel project, String outputPath);

  /// Export as ZIP archive
  Future<String?> exportZip(ProjectModel project, String outputPath);

  /// Export as APK (requires build)
  Future<String?> exportApk(ProjectModel project, String outputPath);

  /// Get export status
  ExportStatus get status;

  /// Check if export is in progress
  bool get isExporting;
}

/// Export status
class ExportStatus {
  final bool inProgress;
  final double progress;
  final String? currentStep;
  final String? error;
  final String? outputPath;

  const ExportStatus({
    this.inProgress = false,
    this.progress = 0,
    this.currentStep,
    this.error,
    this.outputPath,
  });
}

/// Placeholder implementation
class PlaceholderExportService implements ExportService {
  @override
  bool get isExporting => false;

  @override
  ExportStatus get status => const ExportStatus();

  @override
  Future<String?> exportFlutterProject(ProjectModel project, String outputPath) async {
    return null;
  }

  @override
  Future<String?> exportZip(ProjectModel project, String outputPath) async {
    return null;
  }

  @override
  Future<String?> exportApk(ProjectModel project, String outputPath) async {
    return null;
  }
}
