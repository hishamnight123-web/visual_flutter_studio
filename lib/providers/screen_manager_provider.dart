/// Provider for screen management UI state.
/// 
/// Handles screen tab state, creation dialogs, and renaming operations.
/// 
/// EXTENSION POINT: Add screen reordering, duplication, or template selection.
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for screen tab controller state
final screenTabIndexProvider = StateProvider<int>((ref) => 0);

/// Provider for new screen dialog visibility
final newScreenDialogProvider = StateProvider<bool>((ref) => false);

/// Provider for screen being renamed
final renamingScreenIdProvider = StateProvider<String?>((ref) => null);

/// Screen manager actions
class ScreenManagerActions {
  final WidgetRef ref;

  ScreenManagerActions(this.ref);

  void showNewScreenDialog() {
    ref.read(newScreenDialogProvider.notifier).state = true;
  }

  void hideNewScreenDialog() {
    ref.read(newScreenDialogProvider.notifier).state = false;
  }

  void startRenaming(String screenId) {
    ref.read(renamingScreenIdProvider.notifier).state = screenId;
  }

  void stopRenaming() {
    ref.read(renamingScreenIdProvider.notifier).state = null;
  }
}
