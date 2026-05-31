/// Handles node interactions on the canvas.
/// 
/// Processes drag, resize, and selection events.
/// 
/// EXTENSION POINT: Add gesture recognition, keyboard shortcuts, or context menus.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data_models/widget_node.dart';
import '../../../providers/project_provider.dart';
import '../../../providers/selection_provider.dart';
import '../state/canvas_provider.dart';
import '../state/canvas_transformation_provider.dart';
import 'canvas_snapping_engine.dart';

/// Handles node drag operations
class NodeDragHandler {
  final WidgetRef ref;
  final String nodeId;
  late Offset _startPosition;
  late Offset _dragStartOffset;

  NodeDragHandler(this.ref, this.nodeId);

  void onDragStart(Offset localPosition) {
    final transform = ref.read(canvasTransformationProvider);
    _startPosition = transform.localToCanvas(localPosition);

    final node = _getNode();
    if (node != null) {
      _dragStartOffset = node.position;
      ref.read(canvasInteractionProvider.notifier).startDrag(nodeId, _startPosition);
      ref.read(selectedNodeIdProvider.notifier).state = nodeId;
    }
  }

  void onDragUpdate(Offset localPosition) {
    final transform = ref.read(canvasTransformationProvider);
    final currentCanvasPos = transform.localToCanvas(localPosition);
    final delta = currentCanvasPos - _startPosition;

    final node = _getNode();
    if (node == null) return;

    final proposedPosition = _dragStartOffset + delta;

    // Apply snapping
    final screen = ref.read(activeScreenProvider);
    if (screen != null) {
      final otherNodes = screen.nodes.values.where((n) => n.id != nodeId).toList();
      final snapResult = CanvasSnappingEngine.snapMove(
        proposedPosition: proposedPosition,
        nodeSize: node.size,
        otherNodes: otherNodes,
        scale: transform.scale,
      );

      ref.read(designModelProvider.notifier).moveNode(nodeId, snapResult.position);
    } else {
      ref.read(designModelProvider.notifier).moveNode(nodeId, proposedPosition);
    }

    ref.read(canvasInteractionProvider.notifier).updateDrag(currentCanvasPos);
  }

  void onDragEnd() {
    ref.read(canvasInteractionProvider.notifier).endDrag();
  }

  WidgetNode? _getNode() {
    final screen = ref.read(activeScreenProvider);
    return screen?.getNode(nodeId);
  }
}

/// Handles node resize operations
class NodeResizeHandler {
  final WidgetRef ref;
  final String nodeId;
  late Offset _startPosition;
  late Size _startSize;

  NodeResizeHandler(this.ref, this.nodeId);

  void onResizeStart(Offset localPosition) {
    final transform = ref.read(canvasTransformationProvider);
    _startPosition = transform.localToCanvas(localPosition);

    final node = _getNode();
    if (node != null) {
      _startSize = node.size;
      ref.read(canvasInteractionProvider.notifier).startResize(nodeId);
    }
  }

  void onResizeUpdate(Offset localPosition) {
    final transform = ref.read(canvasTransformationProvider);
    final currentCanvasPos = transform.localToCanvas(localPosition);
    final node = _getNode();
    if (node == null) return;

    final delta = currentCanvasPos - _startPosition;
    final newSize = Size(
      (_startSize.width + delta.dx).clamp(20.0, 2000.0),
      (_startSize.height + delta.dy).clamp(20.0, 2000.0),
    );

    ref.read(designModelProvider.notifier).resizeNode(nodeId, newSize);
  }

  void onResizeEnd() {
    ref.read(canvasInteractionProvider.notifier).endResize();
  }

  WidgetNode? _getNode() {
    final screen = ref.read(activeScreenProvider);
    return screen?.getNode(nodeId);
  }
}
