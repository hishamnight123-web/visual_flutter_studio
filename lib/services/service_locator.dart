/// Centralized service registry for dependency injection.
/// 
/// All services are registered here and can be accessed throughout the app.
/// This allows easy swapping of implementations for testing or different platforms.
/// 
/// EXTENSION POINT: Register new services here as the app grows.
import 'storage_service.dart';
import 'file_picker_service.dart';

/// Global service locator
/// 
/// Usage: ServiceLocator.instance.storageService
class ServiceLocator {
  static ServiceLocator? _instance;

  static ServiceLocator get instance {
    _instance ??= ServiceLocator._internal();
    return _instance!;
  }

  // Services
  StorageService storageService;
  FilePickerService filePickerService;

  // Future services (placeholders for now)
  // AIService aiService;
  // CodeGeneratorService codeGeneratorService;
  // ExportService exportService;
  // BuildAutomationService buildAutomationService;

  ServiceLocator._internal() 
      : storageService = FileStorageService(),
        filePickerService = DefaultFilePickerService();

  /// Initialize with custom services (useful for testing)
  static void initialize({
    StorageService? storage,
    FilePickerService? filePicker,
  }) {
    _instance = ServiceLocator._internal();
    if (storage != null) _instance!.storageService = storage;
    if (filePicker != null) _instance!.filePickerService = filePicker;
  }

  /// Reset for testing
  static void reset() {
    _instance = null;
  }
}
