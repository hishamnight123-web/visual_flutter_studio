/// State provider for workspace layout configuration.
/// 
/// Manages sidebar widths, visibility states, and view modes.
/// 
/// EXTENSION POINT: Add workspace presets, layout persistence, or multi-monitor support.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';

/// View modes for the main editor area
enum ViewMode { canvas, code, preview }

/// Workspace layout state
class WorkspaceState {
  final double leftSidebarWidth;
  final double rightSidebarWidth;
  final bool leftSidebarVisible;
  final bool rightSidebarVisible;
  final bool rightPanelIsProperties; // true = Properties, false = AI
  final ViewMode viewMode;

  const WorkspaceState({
    this.leftSidebarWidth = AppConstants.defaultLeftSidebarWidth,
    this.rightSidebarWidth = AppConstants.defaultRightSidebarWidth,
    this.leftSidebarVisible = true,
    this.rightSidebarVisible = true,
    this.rightPanelIsProperties = true,
    this.viewMode = ViewMode.canvas,
  });

  WorkspaceState copyWith({
    double? leftSidebarWidth,
    double? rightSidebarWidth,
    bool? leftSidebarVisible,
    bool? rightSidebarVisible,
    bool? rightPanelIsProperties,
    ViewMode? viewMode,
  }) {
    return WorkspaceState(
      leftSidebarWidth: leftSidebarWidth ?? this.leftSidebarWidth,
      rightSidebarWidth: rightSidebarWidth ?? this.rightSidebarWidth,
      leftSidebarVisible: leftSidebarVisible ?? this.leftSidebarVisible,
      rightSidebarVisible: rightSidebarVisible ?? this.rightSidebarVisible,
      rightPanelIsProperties: rightPanelIsProperties ?? this.rightPanelIsProperties,
      viewMode: viewMode ?? this.viewMode,
    );
  }
}

/// Provider for workspace state
final workspaceProvider = StateNotifierProvider<WorkspaceNotifier, WorkspaceState>((ref) {
  return WorkspaceNotifier();
});

/// Provider for current view mode
final viewModeProvider = Provider<ViewMode>((ref) {
  return ref.watch(workspaceProvider).viewMode;
});

/// Workspace state notifier
class WorkspaceNotifier extends StateNotifier<WorkspaceState> {
  WorkspaceNotifier() : super(const WorkspaceState());

  void setLeftSidebarWidth(double width) {
    state = state.copyWith(
      leftSidebarWidth: width.clamp(
        AppConstants.minSidebarWidth,
        AppConstants.maxSidebarWidth,
      ),
    );
  }

  void setRightSidebarWidth(double width) {
    state = state.copyWith(
      rightSidebarWidth: width.clamp(
        AppConstants.minSidebarWidth,
        AppConstants.maxSidebarWidth,
      ),
    );
  }

  void toggleLeftSidebar() {
    state = state.copyWith(leftSidebarVisible: !state.leftSidebarVisible);
  }

  void toggleRightSidebar() {
    state = state.copyWith(rightSidebarVisible: !state.rightSidebarVisible);
  }

  void toggleRightPanel() {
    state = state.copyWith(rightPanelIsProperties: !state.rightPanelIsProperties);
  }

  void setViewMode(ViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }

  void switchToCanvas() => setViewMode(ViewMode.canvas);
  void switchToCode() => setViewMode(ViewMode.code);
  void switchToPreview() => setViewMode(ViewMode.preview);
}
