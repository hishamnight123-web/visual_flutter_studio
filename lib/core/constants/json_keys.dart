/// Centralized JSON keys for serialization/deserialization.
/// 
/// Using constants prevents typos and makes refactoring easier.
/// All keys used in JSON serialization should be defined here.
class JsonKeys {
  JsonKeys._();

  // Project Model
  static const String projectId = 'id';
  static const String projectName = 'name';
  static const String projectType = 'type';
  static const String targetPlatform = 'targetPlatform';
  static const String screens = 'screens';
  static const String createdAt = 'createdAt';
  static const String modifiedAt = 'modifiedAt';

  // Screen Model
  static const String screenId = 'id';
  static const String screenName = 'name';
  static const String rootNodeId = 'rootNodeId';
  static const String nodes = 'nodes';

  // Widget Node
  static const String nodeId = 'id';
  static const String nodeType = 'type';
  static const String parentId = 'parentId';
  static const String children = 'children';
  static const String position = 'position';
  static const String size = 'size';
  static const String properties = 'properties';
  static const String actions = 'actions';
  static const String visibility = 'visibility';

  // Position
  static const String posX = 'x';
  static const String posY = 'y';

  // Size
  static const String sizeWidth = 'width';
  static const String sizeHeight = 'height';

  // Actions
  static const String actionType = 'type';
  static const String actionTarget = 'target';
  static const String actionParams = 'params';

  // AI
  static const String aiPrompt = 'prompt';
  static const String aiResponse = 'response';
  static const String aiTimestamp = 'timestamp';
}
