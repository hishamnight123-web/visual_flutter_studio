/// Abstract storage service for project persistence.
/// 
/// Defines the contract for saving and loading projects.
/// Concrete implementations handle platform-specific file I/O.
/// 
/// EXTENSION POINT: Add cloud storage, version control, or auto-save features.
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../data_models/design_model.dart';
import '../data_models/project_model.dart';

/// Abstract interface for storage operations
abstract class StorageService {
  /// Save a design model to storage
  Future<void> saveProject(DesignModel model, {String? filePath});

  /// Load a design model from storage
  Future<DesignModel?> loadProject(String filePath);

  /// Get the default projects directory
  Future<String> getDefaultDirectory();

  /// List all saved projects
  Future<List<String>> listProjects();

  /// Delete a project
  Future<void> deleteProject(String filePath);

  /// Check if a file exists
  Future<bool> fileExists(String filePath);

  /// Export project as JSON string
  Future<String> exportToJson(DesignModel model);

  /// Import project from JSON string
  Future<DesignModel?> importFromJson(String jsonString);
}

/// Default file-based storage implementation
class FileStorageService implements StorageService {
  static const String _fileExtension = '.vfs';
  static const String _projectsDirName = 'VisualFlutterStudio';

  @override
  Future<void> saveProject(DesignModel model, {String? filePath}) async {
    if (model.project == null) return;

    final targetPath = filePath ?? await _getDefaultFilePath(model.project!.name);
    final jsonString = jsonEncode(model.toJson());

    final file = File(targetPath);
    await file.create(recursive: true);
    await file.writeAsString(jsonString);
  }

  @override
  Future<DesignModel?> loadProject(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) return null;

      final jsonString = await file.readAsString();
      return importFromJson(jsonString);
    } catch (e) {
      debugPrint('Error loading project: $e');
      return null;
    }
  }

  @override
  Future<String> getDefaultDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final projectsDir = Directory(path.join(appDir.path, _projectsDirName));
    if (!await projectsDir.exists()) {
      await projectsDir.create(recursive: true);
    }
    return projectsDir.path;
  }

  @override
  Future<List<String>> listProjects() async {
    final dir = Directory(await getDefaultDirectory());
    if (!await dir.exists()) return [];

    final files = await dir
        .list()
        .where((f) => f is File && f.path.endsWith(_fileExtension))
        .map((f) => f.path)
        .toList();

    return files;
  }

  @override
  Future<void> deleteProject(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  @override
  Future<bool> fileExists(String filePath) async {
    return File(filePath).exists();
  }

  @override
  Future<String> exportToJson(DesignModel model) async {
    return jsonEncode(model.toJson());
  }

  @override
  Future<DesignModel?> importFromJson(String jsonString) async {
    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return DesignModel.fromJson(json);
    } catch (e) {
      debugPrint('Error parsing JSON: $e');
      return null;
    }
  }

  Future<String> _getDefaultFilePath(String projectName) async {
    final dir = await getDefaultDirectory();
    final sanitizedName = projectName.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
    return path.join(dir, '$sanitizedName$_fileExtension');
  }
}

/// In-memory storage for testing and web fallback
class MemoryStorageService implements StorageService {
  final Map<String, String> _storage = {};

  @override
  Future<void> saveProject(DesignModel model, {String? filePath}) async {
    if (model.project == null) return;
    final key = filePath ?? model.project!.id;
    _storage[key] = jsonEncode(model.toJson());
  }

  @override
  Future<DesignModel?> loadProject(String filePath) async {
    final jsonString = _storage[filePath];
    if (jsonString == null) return null;
    return importFromJson(jsonString);
  }

  @override
  Future<String> getDefaultDirectory() async => 'memory://';

  @override
  Future<List<String>> listProjects() async => _storage.keys.toList();

  @override
  Future<void> deleteProject(String filePath) async {
    _storage.remove(filePath);
  }

  @override
  Future<bool> fileExists(String filePath) async => _storage.containsKey(filePath);

  @override
  Future<String> exportToJson(DesignModel model) async => jsonEncode(model.toJson());

  @override
  Future<DesignModel?> importFromJson(String jsonString) async {
    try {
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return DesignModel.fromJson(json);
    } catch (e) {
      return null;
    }
  }
}
