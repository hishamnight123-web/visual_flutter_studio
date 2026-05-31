/// State provider for canvas interaction state.
/// 
/// Manages selection, dragging, resizing, and multi-select operations.
/// 
/// EXTENSION POINT: Add lasso selection, alignment tools, or grouping.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Canvas interaction modes
enum CanvasMode { select, pan, add }

/// Canvas interaction state
class CanvasInteractionState {
  final CanvasMode mode;
  final String? draggingNodeId;
  final String? resizingNodeId;
  final Offset? dragStartPosition;
  final Offset? dragCurrentPosition;
  final bool isMultiSelectActive;
  final Set<String> selectedNodeIds;

  const CanvasInteractionState({
    this.mode = CanvasMode.select,
    this.draggingNodeId,
    this.resizingNodeId,
    this.dragStartPosition,
    this.dragCurrentPosition,
    this.isMultiSelectActive = false,
    this.selectedNodeIds = const {},
  });

  CanvasInteractionState copyWith({
    CanvasMode? mode,
    String? draggingNodeId,
    String? resizingNodeId,
    Offset? dragStartPosition,
    Offset? dragCurrentPosition,
    bool? isMultiSelectActive,
    Set<String>? selectedNodeIds,
  }) {
    return CanvasInteractionState(
      mode: mode ?? this.mode,
      draggingNodeId: draggingNodeId ?? this.draggingNodeId,
      resizingNodeId: resizingNodeId ?? this.resizingNodeId,
      dragStartPosition: dragStartPosition ?? this.dragStartPosition,
      dragCurrentPosition: dragCurrentPosition ?? this.dragCurrentPosition,
      isMultiSelectActive: isMultiSelectActive ?? this.isMultiSelectActive,
      selectedNodeIds: selectedNodeIds ?? this.selectedNodeIds,
    );
  }

  bool get isDragging => draggingNodeId != null;
  bool get isResizing => resizingNodeId != null;
  bool get hasSelection => selectedNodeIds.isNotEmpty;
}

/// Provider for canvas interaction state
final canvasInteractionProvider = StateNotifierProvider<CanvasInteractionNotifier, CanvasInteractionState>((ref) {
  return CanvasInteractionNotifier();
});

/// Provider for selected node IDs (multi-select support)
final canvasSelectedNodesProvider = Provider<Set<String>>((ref) {
  return ref.watch(canvasInteractionProvider).selectedNodeIds;
});

/// Canvas interaction notifier
class CanvasInteractionNotifier extends StateNotifier<CanvasInteractionState> {
  CanvasInteractionNotifier() : super(const CanvasInteractionState());

  void startDrag(String nodeId, Offset startPosition) {
    state = state.copyWith(
      draggingNodeId: nodeId,
      dragStartPosition: startPosition,
      dragCurrentPosition: startPosition,
    );
  }

  void updateDrag(Offset currentPosition) {
    state = state.copyWith(dragCurrentPosition: currentPosition);
  }

  void endDrag() {
    state = state.copyWith(
      draggingNodeId: null,
      dragStartPosition: null,
      dragCurrentPosition: null,
    );
  }

  void startResize(String nodeId) {
    state = state.copyWith(resizingNodeId: nodeId);
  }

  void endResize() {
    state = state.copyWith(resizingNodeId: null);
  }

  void selectNode(String nodeId, {bool clearOthers = true}) {
    if (clearOthers) {
      state = state.copyWith(selectedNodeIds: {nodeId});
    } else {
      final newSelection = Set<String>.from(state.selectedNodeIds)..add(nodeId);
      state = state.copyWith(selectedNodeIds: newSelection);
    }
  }

  void deselectNode(String nodeId) {
    final newSelection = Set<String>.from(state.selectedNodeIds)..remove(nodeId);
    state = state.copyWith(selectedNodeIds: newSelection);
  }

  void clearSelection() {
    state = state.copyWith(selectedNodeIds: {});
  }

  void setMode(CanvasMode mode) {
    state = state.copyWith(mode: mode);
  }
}
