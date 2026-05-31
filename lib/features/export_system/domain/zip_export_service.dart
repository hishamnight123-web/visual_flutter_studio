/// ZIP archive export service.
/// 
/// FUTURE IMPLEMENTATION: Use archive package to create ZIP files.
import '../../../data_models/project_model.dart';
import 'export_service.dart';

class ZipExportService extends PlaceholderExportService {
  /// Create ZIP archive from Flutter project
  /// 
  /// FUTURE: Implement using archive: ^3.4.9
  Future<String?> createZipArchive(String sourceDir, String outputPath) async {
    // Placeholder
    return null;
  }
}
