/// State provider for canvas transformation (zoom/pan).
/// 
/// Manages the view transformation matrix for the canvas.
/// 
/// EXTENSION POINT: Add fit-to-screen, zoom to selection, or minimap.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/canvas_math.dart';

/// Canvas transformation state
class CanvasTransformationState {
  final double scale;
  final Offset offset;
  final bool isPanning;

  const CanvasTransformationState({
    this.scale = AppConstants.defaultZoom,
    this.offset = Offset.zero,
    this.isPanning = false,
  });

  CanvasTransformationState copyWith({
    double? scale,
    Offset? offset,
    bool? isPanning,
  }) {
    return CanvasTransformationState(
      scale: scale ?? this.scale,
      offset: offset ?? this.offset,
      isPanning: isPanning ?? this.isPanning,
    );
  }

  Matrix4 get transformMatrix {
    final matrix = Matrix4.identity();
    matrix.translate(offset.dx, offset.dy);
    matrix.scale(scale);
    return matrix;
  }

  Offset localToCanvas(Offset local) {
    return CanvasMath.canvasToLocal(local, transformMatrix);
  }

  Offset canvasToLocal(Offset canvas) {
    return CanvasMath.localToCanvas(canvas, transformMatrix);
  }
}

/// Provider for canvas transformation
final canvasTransformationProvider = StateNotifierProvider<CanvasTransformationNotifier, CanvasTransformationState>((ref) {
  return CanvasTransformationNotifier();
});

/// Provider for current zoom level
final canvasZoomProvider = Provider<double>((ref) {
  return ref.watch(canvasTransformationProvider).scale;
});

/// Canvas transformation notifier
class CanvasTransformationNotifier extends StateNotifier<CanvasTransformationState> {
  CanvasTransformationNotifier() : super(const CanvasTransformationState());

  void zoom(double delta, {Offset? focalPoint}) {
    final newScale = CanvasMath.clamp(
      state.scale + delta,
      AppConstants.minZoom,
      AppConstants.maxZoom,
    );

    // Zoom towards focal point if provided
    if (focalPoint != null && newScale != state.scale) {
      final scaleRatio = newScale / state.scale;
      final newOffset = focalPoint - (focalPoint - state.offset) * scaleRatio;
      state = state.copyWith(scale: newScale, offset: newOffset);
    } else {
      state = state.copyWith(scale: newScale);
    }
  }

  void zoomIn() => zoom(0.25);
  void zoomOut() => zoom(-0.25);

  void resetZoom() {
    state = const CanvasTransformationState();
  }

  void pan(Offset delta) {
    state = state.copyWith(offset: state.offset + delta);
  }

  void startPanning() {
    state = state.copyWith(isPanning: true);
  }

  void endPanning() {
    state = state.copyWith(isPanning: false);
  }

  void fitToBounds(Rect bounds, Size viewportSize) {
    final padding = 40.0;
    final availableWidth = viewportSize.width - padding * 2;
    final availableHeight = viewportSize.height - padding * 2;

    final scaleX = availableWidth / bounds.width;
    final scaleY = availableHeight / bounds.height;
    final newScale = CanvasMath.clamp(
      scaleX < scaleY ? scaleX : scaleY,
      AppConstants.minZoom,
      AppConstants.maxZoom,
    );

    final centerX = bounds.center.dx * newScale;
    final centerY = bounds.center.dy * newScale;
    final newOffset = Offset(
      viewportSize.width / 2 - centerX,
      viewportSize.height / 2 - centerY,
    );

    state = state.copyWith(scale: newScale, offset: newOffset);
  }
}
