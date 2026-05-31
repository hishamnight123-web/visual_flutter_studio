/// Represents a single screen/page in a Flutter application.
/// 
/// Each screen contains a collection of widget nodes that form the UI.
/// Screens can be connected via navigation actions.
/// 
/// EXTENSION POINT: Add navigation transitions, route parameters, or
/// screen-level animations here.
import 'dart:collection';
import 'package:flutter/material.dart';
import '../../core/utils/id_generator.dart';
import 'widget_node.dart';

class ScreenModel {
  /// Unique identifier for this screen
  final String id;

  /// Human-readable name (e.g., "Home", "Profile")
  final String name;

  /// ID of the root node (typically a Scaffold or Container)
  final String? rootNodeId;

  /// Map of all nodes in this screen, keyed by node ID
  final Map<String, WidgetNode> nodes;

  const ScreenModel({
    required this.id,
    required this.name,
    this.rootNodeId,
    this.nodes = const {},
  });

  /// Create a new screen with a default root container
  factory ScreenModel.create({
    String? id,
    required String name,
  }) {
    final screenId = id ?? IdGenerator.generateScreenId();
    final rootNode = WidgetNode.create(
      type: WidgetType.container,
      id: '${screenId}_root',
      position: const Offset(0, 0),
      size: const Size(375, 812), // Mobile default
      properties: {
        'color': '#FFFFFFFF',
      },
    );

    return ScreenModel(
      id: screenId,
      name: name,
      rootNodeId: rootNode.id,
      nodes: {rootNode.id: rootNode},
    );
  }

  /// Create a copy with modified fields
  ScreenModel copyWith({
    String? id,
    String? name,
    String? rootNodeId,
    Map<String, WidgetNode>? nodes,
  }) {
    return ScreenModel(
      id: id ?? this.id,
      name: name ?? this.name,
      rootNodeId: rootNodeId ?? this.rootNodeId,
      nodes: nodes ?? this.nodes,
    );
  }

  /// Add a node to this screen
  ScreenModel addNode(WidgetNode node) {
    final newNodes = Map<String, WidgetNode>.from(nodes);
    newNodes[node.id] = node;
    return copyWith(nodes: newNodes);
  }

  /// Remove a node from this screen
  ScreenModel removeNode(String nodeId) {
    final newNodes = Map<String, WidgetNode>.from(nodes);
    newNodes.remove(nodeId);
    return copyWith(nodes: newNodes);
  }

  /// Update a node in this screen
  ScreenModel updateNode(WidgetNode node) {
    final newNodes = Map<String, WidgetNode>.from(nodes);
    newNodes[node.id] = node;
    return copyWith(nodes: newNodes);
  }

  /// Get a node by ID
  WidgetNode? getNode(String nodeId) => nodes[nodeId];

  /// Get the root node
  WidgetNode? get rootNode => rootNodeId != null ? nodes[rootNodeId] : null;

  /// Get all top-level nodes (nodes without a parent)
  List<WidgetNode> get topLevelNodes {
    return nodes.values.where((n) => n.parentId == null).toList();
  }

  /// Get children of a specific node
  List<WidgetNode> getChildren(String parentId) {
    final parent = nodes[parentId];
    if (parent == null) return [];
    return parent.children
        .map((id) => nodes[id])
        .whereType<WidgetNode>()
        .toList();
  }

  /// Get the parent of a node
  WidgetNode? getParent(String nodeId) {
    final node = nodes[nodeId];
    if (node?.parentId == null) return null;
    return nodes[node?.parentId];
  }

  /// Get all nodes sorted by z-order (for rendering)
  List<WidgetNode> get nodesInRenderOrder {
    final result = <WidgetNode>[];
    final visited = <String>{};

    void visit(String nodeId) {
      if (visited.contains(nodeId)) return;
      visited.add(nodeId);
      final node = nodes[nodeId];
      if (node == null) return;
      result.add(node);
      for (final childId in node.children) {
        visit(childId);
      }
    }

    for (final node in nodes.values.where((n) => n.parentId == null)) {
      visit(node.id);
    }
    return result;
  }

  // JSON Serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rootNodeId': rootNodeId,
      'nodes': nodes.map((key, value) => MapEntry(key, value.toJson())),
    };
  }

  factory ScreenModel.fromJson(Map<String, dynamic> json) {
    final nodesJson = json['nodes'] as Map<String, dynamic>?;
    final nodes = nodesJson?.map(
          (key, value) => MapEntry(key, WidgetNode.fromJson(value as Map<String, dynamic>)),
        ) ??
        {};

    return ScreenModel(
      id: json['id'] as String,
      name: json['name'] as String,
      rootNodeId: json['rootNodeId'] as String?,
      nodes: nodes,
    );
  }

  @override
  String toString() => 'ScreenModel(id: $id, name: $name, nodes: ${nodes.length})';
}
