/// Riverpod provider for AI assistant state.
/// 
/// Manages AI panel UI state and orchestrates AI requests.
/// 
/// EXTENSION POINT: Add request history, prompt templates, or streaming responses.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/ai_service.dart';
import '../domain/ai_request_model.dart';
import '../domain/ai_response_model.dart';

/// Provider for AI service instance
final aiServiceProvider = Provider<AIService>((ref) {
  return PlaceholderAIService();
});

/// Provider for AI panel state
final aiPanelStateProvider = StateNotifierProvider<AIPanelNotifier, AIPanelState>((ref) {
  return AIPanelNotifier(ref);
});

/// Provider for AI request history
final aiHistoryProvider = StateProvider<List<AIRequest>>((ref) => const []);

/// AI panel state
class AIPanelState {
  final bool isLoading;
  final String? currentResponse;
  final String? error;
  final List<String> suggestions;

  const AIPanelState({
    this.isLoading = false,
    this.currentResponse,
    this.error,
    this.suggestions = const [],
  });

  AIPanelState copyWith({
    bool? isLoading,
    String? currentResponse,
    String? error,
    List<String>? suggestions,
  }) {
    return AIPanelState(
      isLoading: isLoading ?? this.isLoading,
      currentResponse: currentResponse ?? this.currentResponse,
      error: error ?? this.error,
      suggestions: suggestions ?? this.suggestions,
    );
  }
}

/// AI panel state notifier
class AIPanelNotifier extends StateNotifier<AIPanelState> {
  final Ref ref;

  AIPanelNotifier(this.ref) : super(const AIPanelState());

  Future<void> sendPrompt(String prompt) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final service = ref.read(aiServiceProvider);
      final request = AIRequest(prompt: prompt);
      final response = await service.sendPrompt(request);

      if (response.success) {
        state = state.copyWith(
          isLoading: false,
          currentResponse: response.message,
          suggestions: response.suggestedActions,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: response.error ?? 'Unknown error',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void clearResponse() {
    state = const AIPanelState();
  }
}
