/// Canvas snapping engine for alignment guides.
/// 
/// Calculates snap positions and draws visual guides during drag operations.
/// 
/// EXTENSION POINT: Add smart guides, spacing distribution, or pixel-perfect mode.
import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/canvas_math.dart';
import '../../../data_models/widget_node.dart';

/// Snap result containing the snapped position and guide lines
class SnapResult {
  final Offset position;
  final List<SnapGuide> guides;
  final bool didSnap;

  const SnapResult({
    required this.position,
    this.guides = const [],
    this.didSnap = false,
  });
}

/// Visual snap guide line
class SnapGuide {
  final Offset start;
  final Offset end;
  final bool isHorizontal;

  const SnapGuide({
    required this.start,
    required this.end,
    required this.isHorizontal,
  });
}

/// Snapping engine for canvas operations
class CanvasSnappingEngine {
  CanvasSnappingEngine._();

  /// Calculate snapped position for a node being moved
  static SnapResult snapMove({
    required Offset proposedPosition,
    required Size nodeSize,
    required List<WidgetNode> otherNodes,
    required double scale,
    bool enableGridSnap = true,
  }) {
    final threshold = AppConstants.snapThreshold / scale;
    var snappedX = proposedPosition.dx;
    var snappedY = proposedPosition.dy;
    final guides = <SnapGuide>[];
    var didSnap = false;

    // Grid snapping
    if (enableGridSnap) {
      final gridSize = AppConstants.gridSize / scale;
      snappedX = CanvasMath.snapToGrid(snappedX, gridSize);
      snappedY = CanvasMath.snapToGrid(snappedY, gridSize);
    }

    // Node-to-node snapping
    final proposedRect = Rect.fromLTWH(snappedX, snappedY, nodeSize.width, nodeSize.height);
    final proposedEdges = _getEdgePositions(proposedRect);

    for (final other in otherNodes) {
      final otherRect = other.bounds;
      final otherEdges = _getEdgePositions(otherRect);

      // Horizontal snapping (X axis)
      for (final proposedEdge in proposedEdges.horizontal) {
        for (final otherEdge in otherEdges.horizontal) {
          if (CanvasMath.isWithinSnapThreshold(proposedEdge, otherEdge, threshold)) {
            snappedX += otherEdge - proposedEdge;
            guides.add(_createVerticalGuide(otherEdge, proposedRect, otherRect));
            didSnap = true;
          }
        }
      }

      // Vertical snapping (Y axis)
      for (final proposedEdge in proposedEdges.vertical) {
        for (final otherEdge in otherEdges.vertical) {
          if (CanvasMath.isWithinSnapThreshold(proposedEdge, otherEdge, threshold)) {
            snappedY += otherEdge - proposedEdge;
            guides.add(_createHorizontalGuide(otherEdge, proposedRect, otherRect));
            didSnap = true;
          }
        }
      }
    }

    return SnapResult(
      position: Offset(snappedX, snappedY),
      guides: guides,
      didSnap: didSnap,
    );
  }

  /// Calculate snapped size for a node being resized
  static SnapResult snapResize({
    required Offset proposedPosition,
    required Size proposedSize,
    required List<WidgetNode> otherNodes,
    required double scale,
  }) {
    final threshold = AppConstants.snapThreshold / scale;
    var snappedWidth = proposedSize.width;
    var snappedHeight = proposedSize.height;
    final guides = <SnapGuide>[];
    var didSnap = false;

    final proposedRect = Rect.fromLTWH(
      proposedPosition.dx,
      proposedPosition.dy,
      proposedSize.width,
      proposedSize.height,
    );
    final edges = _getEdgePositions(proposedRect);

    for (final other in otherNodes) {
      final otherRect = other.bounds;
      final otherEdges = _getEdgePositions(otherRect);

      // Snap right edge
      if (CanvasMath.isWithinSnapThreshold(edges.right, otherEdges.left, threshold)) {
        snappedWidth = otherRect.left - proposedPosition.dx;
        guides.add(_createVerticalGuide(otherRect.left, proposedRect, otherRect));
        didSnap = true;
      }

      // Snap bottom edge
      if (CanvasMath.isWithinSnapThreshold(edges.bottom, otherEdges.top, threshold)) {
        snappedHeight = otherRect.top - proposedPosition.dy;
        guides.add(_createHorizontalGuide(otherRect.top, proposedRect, otherRect));
        didSnap = true;
      }
    }

    return SnapResult(
      position: proposedPosition,
      guides: guides,
      didSnap: didSnap,
    );
  }

  static _EdgePositions _getEdgePositions(Rect rect) {
    return _EdgePositions(
      left: rect.left,
      centerX: rect.center.dx,
      right: rect.right,
      top: rect.top,
      centerY: rect.center.dy,
      bottom: rect.bottom,
    );
  }

  static SnapGuide _createVerticalGuide(double x, Rect rect1, Rect rect2) {
    final minY = rect1.top < rect2.top ? rect1.top : rect2.top;
    final maxY = rect1.bottom > rect2.bottom ? rect1.bottom : rect2.bottom;
    return SnapGuide(
      start: Offset(x, minY - 20),
      end: Offset(x, maxY + 20),
      isHorizontal: false,
    );
  }

  static SnapGuide _createHorizontalGuide(double y, Rect rect1, Rect rect2) {
    final minX = rect1.left < rect2.left ? rect1.left : rect2.left;
    final maxX = rect1.right > rect2.right ? rect1.right : rect2.right;
    return SnapGuide(
      start: Offset(minX - 20, y),
      end: Offset(maxX + 20, y),
      isHorizontal: true,
    );
  }
}

class _EdgePositions {
  final double left;
  final double centerX;
  final double right;
  final double top;
  final double centerY;
  final double bottom;

  List<double> get horizontal => [left, centerX, right];
  List<double> get vertical => [top, centerY, bottom];

  _EdgePositions({
    required this.left,
    required this.centerX,
    required this.right,
    required this.top,
    required this.centerY,
    required this.bottom,
  });
}
