/// Riverpod provider for export system state.
/// 
/// Manages export progress and UI state.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/export_service.dart';

/// Provider for export service
final exportServiceProvider = Provider<ExportService>((ref) {
  return PlaceholderExportService();
});

/// Export state
class ExportState {
  final bool isExporting;
  final double progress;
  final String? currentStep;
  final String? error;
  final String? lastExportPath;

  const ExportState({
    this.isExporting = false,
    this.progress = 0,
    this.currentStep,
    this.error,
    this.lastExportPath,
  });

  ExportState copyWith({
    bool? isExporting,
    double? progress,
    String? currentStep,
    String? error,
    String? lastExportPath,
  }) {
    return ExportState(
      isExporting: isExporting ?? this.isExporting,
      progress: progress ?? this.progress,
      currentStep: currentStep ?? this.currentStep,
      error: error ?? this.error,
      lastExportPath: lastExportPath ?? this.lastExportPath,
    );
  }
}

final exportStateProvider = StateNotifierProvider<ExportNotifier, ExportState>((ref) {
  return ExportNotifier();
});

class ExportNotifier extends StateNotifier<ExportState> {
  ExportNotifier() : super(const ExportState());

  void startExport() {
    state = state.copyWith(isExporting: true, progress: 0, error: null);
  }

  void updateProgress(double progress, String step) {
    state = state.copyWith(progress: progress, currentStep: step);
  }

  void finishExport(String path) {
    state = state.copyWith(isExporting: false, progress: 1, lastExportPath: path);
  }

  void setError(String error) {
    state = state.copyWith(isExporting: false, error: error);
  }
}
