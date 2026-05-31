/// Utility for generating unique identifiers across the application.
/// 
/// Uses UUID v4 for global uniqueness. Can be swapped for a different
/// strategy in the future without affecting other code.
/// 
/// EXTENSION POINT: Replace with custom ID strategy if needed.
import 'package:uuid/uuid.dart';

class IdGenerator {
  static const Uuid _uuid = Uuid();

  IdGenerator._();

  /// Generate a unique ID with optional prefix
  /// 
  /// [prefix] helps identify the type of entity (e.g., 'node', 'screen', 'project')
  static String generate({String prefix = 'id'}) {
    return '${prefix}_${_uuid.v4().substring(0, 8)}';
  }

  /// Generate a node-specific ID
  static String generateNodeId(String widgetType) {
    return generate(prefix: 'node_${widgetType.toLowerCase()}');
  }

  /// Generate a screen ID
  static String generateScreenId() {
    return generate(prefix: 'screen');
  }

  /// Generate a project ID
  static String generateProjectId() {
    return generate(prefix: 'project');
  }
}
