/// Global application constants.
/// 
/// All hardcoded values that might need adjustment across the app
/// should be defined here for easy maintenance.
class AppConstants {
  AppConstants._();

  // Canvas
  static const double defaultCanvasWidth = 800.0;
  static const double defaultCanvasHeight = 600.0;
  static const double minZoom = 0.25;
  static const double maxZoom = 4.0;
  static const double defaultZoom = 1.0;
  static const double gridSize = 20.0;
  static const double snapThreshold = 8.0;

  // Node defaults
  static const double defaultNodeWidth = 100.0;
  static const double defaultNodeHeight = 50.0;
  static const double minNodeSize = 20.0;
  static const double resizeHandleSize = 12.0;

  // Sidebar defaults
  static const double defaultLeftSidebarWidth = 240.0;
  static const double defaultRightSidebarWidth = 300.0;
  static const double minSidebarWidth = 180.0;
  static const double maxSidebarWidth = 500.0;

  // UI
  static const double menuBarHeight = 40.0;
  static const double tabBarHeight = 36.0;

  // File extensions
  static const String projectExtension = 'vfs';
  static const String projectMimeType = 'application/json';

  // History
  static const int maxHistorySteps = 50;
}
