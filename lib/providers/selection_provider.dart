/// Riverpod provider for selection state.
/// 
/// Tracks which widget node is currently selected on the canvas.
/// This drives the Properties panel and canvas visual feedback.
/// 
/// EXTENSION POINT: Add multi-selection, group selection, or selection history.
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for the currently selected node ID
final selectedNodeIdProvider = StateProvider<String?>((ref) => null);

/// Provider for whether a node is selected
final isNodeSelectedProvider = Provider.family<bool, String>((ref, nodeId) {
  return ref.watch(selectedNodeIdProvider) == nodeId;
});

/// Provider to check if any node is selected
final hasSelectionProvider = Provider<bool>((ref) {
  return ref.watch(selectedNodeIdProvider) != null;
});

/// Actions for selection management
class SelectionActions {
  final WidgetRef ref;

  SelectionActions(this.ref);

  /// Select a node
  void select(String? nodeId) {
    ref.read(selectedNodeIdProvider.notifier).state = nodeId;
  }

  /// Deselect all
  void deselect() {
    ref.read(selectedNodeIdProvider.notifier).state = null;
  }

  /// Toggle selection
  void toggle(String nodeId) {
    final current = ref.read(selectedNodeIdProvider);
    if (current == nodeId) {
      deselect();
    } else {
      select(nodeId);
    }
  }
}
