/// Mathematical utilities for canvas operations.
/// 
/// Handles coordinate transformations, snapping calculations,
/// and geometric operations on the canvas.
/// 
/// EXTENSION POINT: Add more geometric utilities as canvas features grow.
import 'dart:math';
import 'package:flutter/material.dart';

class CanvasMath {
  CanvasMath._();

  /// Snap a value to the nearest grid point
  static double snapToGrid(double value, double gridSize) {
    return (value / gridSize).round() * gridSize;
  }

  /// Check if two values are within snapping distance
  static bool isWithinSnapThreshold(double a, double b, double threshold) {
    return (a - b).abs() <= threshold;
  }

  /// Find the nearest snap point among candidates
  static double? findNearestSnap(
    double value,
    List<double> candidates,
    double threshold,
  ) {
    double? nearest;
    double minDistance = threshold;

    for (final candidate in candidates) {
      final distance = (value - candidate).abs();
      if (distance < minDistance) {
        minDistance = distance;
        nearest = candidate;
      }
    }

    return nearest;
  }

  /// Transform local coordinates to canvas coordinates
  static Offset localToCanvas(Offset local, Matrix4 transform) {
    final vector = transform.transformed3(Vector3(local.dx, local.dy, 0));
    return Offset(vector.x, vector.y);
  }

  /// Transform canvas coordinates to local coordinates
  static Offset canvasToLocal(Offset canvas, Matrix4 transform) {
    final inverse = Matrix4.inverted(transform);
    final vector = inverse.transformed3(Vector3(canvas.dx, canvas.dy, 0));
    return Offset(vector.x, vector.y);
  }

  /// Calculate distance between two points
  static double distance(Offset a, Offset b) {
    return sqrt(pow(a.dx - b.dx, 2) + pow(a.dy - b.dy, 2));
  }

  /// Clamp a value between min and max
  static double clamp(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  /// Check if a point is inside a rectangle
  static bool containsPoint(Rect rect, Offset point) {
    return rect.contains(point);
  }

  /// Get all edge positions of a rectangle for snapping
  static List<double> getHorizontalEdges(Rect rect) {
    return [rect.left, rect.center.dx, rect.right];
  }

  static List<double> getVerticalEdges(Rect rect) {
    return [rect.top, rect.center.dy, rect.bottom];
  }

  /// Calculate the center point of a rectangle
  static Offset centerOf(Rect rect) {
    return rect.center;
  }
}
