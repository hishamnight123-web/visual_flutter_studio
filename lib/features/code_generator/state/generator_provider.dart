/// Riverpod provider for code generator state.
/// 
/// Manages generated code and compilation status.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/code_generator_service.dart';
import '../../../providers/project_provider.dart';

/// Provider for code generator service
final codeGeneratorServiceProvider = Provider<CodeGeneratorService>((ref) {
  return PlaceholderCodeGeneratorService();
});

/// Provider for generated code
final generatedCodeProvider = Provider<String>((ref) {
  final project = ref.watch(projectProvider);
  if (project == null) return '// No project loaded';

  final service = ref.watch(codeGeneratorServiceProvider);
  return service.generateProject(project);
});

/// Provider for current screen code
final currentScreenCodeProvider = Provider<String>((ref) {
  final screen = ref.watch(activeScreenProvider);
  if (screen == null) return '// No active screen';

  final service = ref.watch(codeGeneratorServiceProvider);
  return service.generateScreen(screen);
});

/// Generator state
class GeneratorState {
  final bool isGenerating;
  final String? error;
  final DateTime? lastGenerated;

  const GeneratorState({
    this.isGenerating = false,
    this.error,
    this.lastGenerated,
  });

  GeneratorState copyWith({
    bool? isGenerating,
    String? error,
    DateTime? lastGenerated,
  }) {
    return GeneratorState(
      isGenerating: isGenerating ?? this.isGenerating,
      error: error ?? this.error,
      lastGenerated: lastGenerated ?? this.lastGenerated,
    );
  }
}

final generatorStateProvider = StateNotifierProvider<GeneratorNotifier, GeneratorState>((ref) {
  return GeneratorNotifier();
});

class GeneratorNotifier extends StateNotifier<GeneratorState> {
  GeneratorNotifier() : super(const GeneratorState());

  void startGeneration() {
    state = state.copyWith(isGenerating: true, error: null);
  }

  void finishGeneration() {
    state = state.copyWith(isGenerating: false, lastGenerated: DateTime.now());
  }

  void setError(String error) {
    state = state.copyWith(isGenerating: false, error: error);
  }
}
