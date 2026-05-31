/// Service for file picking operations.
/// 
/// Abstracts platform-specific file dialogs.
/// 
/// EXTENSION POINT: Add drag-and-drop support, recent files, or cloud storage browsing.
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

/// Abstract interface for file picking
abstract class FilePickerService {
  /// Pick a project file to open
  Future<String?> pickProjectFile();

  /// Pick a location to save a project
  Future<String?> pickSaveLocation(String defaultName);

  /// Pick an image file
  Future<String?> pickImage();

  /// Pick multiple files
  Future<List<String>> pickMultipleFiles();
}

/// Desktop/mobile file picker implementation
class DefaultFilePickerService implements FilePickerService {
  static const List<String> _allowedExtensions = ['vfs', 'json'];

  @override
  Future<String?> pickProjectFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: _allowedExtensions,
        dialogTitle: 'Open Visual Flutter Studio Project',
      );
      return result?.files.single.path;
    } catch (e) {
      debugPrint('Error picking file: $e');
      return null;
    }
  }

  @override
  Future<String?> pickSaveLocation(String defaultName) async {
    try {
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Save Project',
        fileName: '$defaultName.vfs',
        type: FileType.custom,
        allowedExtensions: ['vfs'],
      );
      // Ensure .vfs extension
      if (result != null && !result.endsWith('.vfs')) {
        return '$result.vfs';
      }
      return result;
    } catch (e) {
      debugPrint('Error picking save location: $e');
      return null;
    }
  }

  @override
  Future<String?> pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      return result?.files.single.path;
    } catch (e) {
      debugPrint('Error picking image: $e');
      return null;
    }
  }

  @override
  Future<List<String>> pickMultipleFiles() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
      );
      return result?.files.map((f) => f.path ?? '').where((p) => p.isNotEmpty).toList() ?? [];
    } catch (e) {
      debugPrint('Error picking files: $e');
      return [];
    }
  }
}
