/// Core design node representing a single Flutter widget in the visual editor.
/// 
/// This is the atomic unit of the Design Model. Every widget on the canvas
/// is represented by a WidgetNode. The design model is the single source of truth.
/// 
/// EXTENSION POINT: Add new fields here for advanced widget features like
/// animations, constraints, or responsive behavior.
import 'package:flutter/material.dart';
import '../../core/constants/widget_types.dart';
import '../../core/utils/id_generator.dart';
import '../../core/utils/json_helpers.dart';

/// Represents a widget node in the design model
class WidgetNode {
  /// Unique identifier for this node
  final String id;

  /// Type of Flutter widget this node represents
  final WidgetType type;

  /// ID of the parent node (null for root nodes)
  final String? parentId;

  /// IDs of child nodes (for layout widgets)
  final List<String> children;

  /// Position on the canvas
  final Offset position;

  /// Size of the widget
  final Size size;

  /// Widget-specific properties (colors, text, etc.)
  final Map<String, dynamic> properties;

  /// Actions associated with this widget (onPressed, onChanged, etc.)
  final Map<String, dynamic> actions;

  /// Whether the widget is visible on the canvas
  final bool visibility;

  const WidgetNode({
    required this.id,
    required this.type,
    this.parentId,
    this.children = const [],
    required this.position,
    required this.size,
    this.properties = const {},
    this.actions = const {},
    this.visibility = true,
  });

  /// Create a new WidgetNode with default values for a given type
  factory WidgetNode.create({
    required WidgetType type,
    String? id,
    String? parentId,
    Offset position = Offset.zero,
    Size size = const Size(100, 50),
    Map<String, dynamic>? properties,
  }) {
    return WidgetNode(
      id: id ?? IdGenerator.generateNodeId(type.name),
      type: type,
      parentId: parentId,
      position: position,
      size: size,
      properties: {...type.defaultProperties, ...?properties},
    );
  }

  /// Create a copy with modified fields
  WidgetNode copyWith({
    String? id,
    WidgetType? type,
    String? parentId,
    List<String>? children,
    Offset? position,
    Size? size,
    Map<String, dynamic>? properties,
    Map<String, dynamic>? actions,
    bool? visibility,
  }) {
    return WidgetNode(
      id: id ?? this.id,
      type: type ?? this.type,
      parentId: parentId ?? this.parentId,
      children: children ?? this.children,
      position: position ?? this.position,
      size: size ?? this.size,
      properties: properties ?? this.properties,
      actions: actions ?? this.actions,
      visibility: visibility ?? this.visibility,
    );
  }

  /// Update a single property
  WidgetNode updateProperty(String key, dynamic value) {
    final newProperties = Map<String, dynamic>.from(properties);
    newProperties[key] = value;
    return copyWith(properties: newProperties);
  }

  /// Update multiple properties
  WidgetNode updateProperties(Map<String, dynamic> updates) {
    final newProperties = Map<String, dynamic>.from(properties);
    newProperties.addAll(updates);
    return copyWith(properties: newProperties);
  }

  /// Add a child node ID
  WidgetNode addChild(String childId) {
    if (!type.canHaveChildren) return this;
    final newChildren = List<String>.from(children)..add(childId);
    return copyWith(children: newChildren);
  }

  /// Remove a child node ID
  WidgetNode removeChild(String childId) {
    final newChildren = List<String>.from(children)..remove(childId);
    return copyWith(children: newChildren);
  }

  /// Get the bounding rectangle of this node
  Rect get bounds => Rect.fromLTWH(position.dx, position.dy, size.width, size.height);

  /// Get center point
  Offset get center => Offset(
    position.dx + size.width / 2,
    position.dy + size.height / 2,
  );

  // JSON Serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'parentId': parentId,
      'children': children,
      'position': JsonHelpers.offsetToJson(position),
      'size': JsonHelpers.sizeToJson(size),
      'properties': properties,
      'actions': actions,
      'visibility': visibility,
    };
  }

  factory WidgetNode.fromJson(Map<String, dynamic> json) {
    return WidgetNode(
      id: json['id'] as String,
      type: WidgetType.values.byName(json['type'] as String),
      parentId: json['parentId'] as String?,
      children: (json['children'] as List<dynamic>?)?.cast<String>() ?? [],
      position: JsonHelpers.offsetFromJson(json['position'] as Map<String, dynamic>?) ?? Offset.zero,
      size: JsonHelpers.sizeFromJson(json['size'] as Map<String, dynamic>?) ?? const Size(100, 50),
      properties: (json['properties'] as Map<String, dynamic>?)?.cast<String, dynamic>() ?? {},
      actions: (json['actions'] as Map<String, dynamic>?)?.cast<String, dynamic>() ?? {},
      visibility: json['visibility'] as bool? ?? true,
    );
  }

  @override
  String toString() => 'WidgetNode(id: $id, type: ${type.name}, pos: $position, size: $size)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WidgetNode &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
