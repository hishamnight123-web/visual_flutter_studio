/// Riverpod provider for undo/redo history.
/// 
/// Maintains a stack of DesignModel snapshots for undo/redo functionality.
/// 
/// EXTENSION POINT: Add branching history, time-travel debugging, or
/// persistent history for crash recovery.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data_models/design_model.dart';
import '../core/constants/app_constants.dart';

/// Provider for history state
final historyProvider = StateNotifierProvider<HistoryNotifier, HistoryState>((ref) {
  return HistoryNotifier();
});

/// Provider to check if undo is available
final canUndoProvider = Provider<bool>((ref) {
  return ref.watch(historyProvider).canUndo;
});

/// Provider to check if redo is available
final canRedoProvider = Provider<bool>((ref) {
  return ref.watch(historyProvider).canRedo;
});

/// History state containing undo/redo stacks
class HistoryState {
  final List<DesignModel> undoStack;
  final List<DesignModel> redoStack;
  final int maxSteps;

  const HistoryState({
    this.undoStack = const [],
    this.redoStack = const [],
    this.maxSteps = AppConstants.maxHistorySteps,
  });

  bool get canUndo => undoStack.isNotEmpty;
  bool get canRedo => redoStack.isNotEmpty;

  HistoryState copyWith({
    List<DesignModel>? undoStack,
    List<DesignModel>? redoStack,
    int? maxSteps,
  }) {
    return HistoryState(
      undoStack: undoStack ?? this.undoStack,
      redoStack: redoStack ?? this.redoStack,
      maxSteps: maxSteps ?? this.maxSteps,
    );
  }
}

/// History notifier for undo/redo operations
class HistoryNotifier extends StateNotifier<HistoryState> {
  HistoryNotifier() : super(const HistoryState());

  /// Save a snapshot before making changes
  void saveSnapshot(DesignModel model) {
    final newUndo = List<DesignModel>.from(state.undoStack)..add(model);

    // Limit stack size
    if (newUndo.length > state.maxSteps) {
      newUndo.removeAt(0);
    }

    state = state.copyWith(
      undoStack: newUndo,
      redoStack: [], // Clear redo on new action
    );
  }

  /// Undo the last action
  DesignModel? undo(DesignModel current) {
    if (!state.canUndo) return null;

    final newUndo = List<DesignModel>.from(state.undoStack);
    final previous = newUndo.removeLast();

    final newRedo = List<DesignModel>.from(state.redoStack)..add(current);

    state = state.copyWith(
      undoStack: newUndo,
      redoStack: newRedo,
    );

    return previous;
  }

  /// Redo the last undone action
  DesignModel? redo(DesignModel current) {
    if (!state.canRedo) return null;

    final newRedo = List<DesignModel>.from(state.redoStack);
    final next = newRedo.removeLast();

    final newUndo = List<DesignModel>.from(state.undoStack)..add(current);

    state = state.copyWith(
      undoStack: newUndo,
      redoStack: newRedo,
    );

    return next;
  }

  /// Clear all history
  void clear() {
    state = const HistoryState();
  }
}
