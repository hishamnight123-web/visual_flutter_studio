/// Abstract interface for AI assistant functionality.
/// 
/// Defines the contract for AI operations. Concrete implementations
/// will connect to LLM APIs (Gemini, OpenAI, etc.).
/// 
/// FUTURE IMPLEMENTATION: Connect to Gemini/OpenAI with structured JSON output.
import '../../../data_models/design_model.dart';
import 'ai_request_model.dart';
import 'ai_response_model.dart';

/// Abstract AI service interface
abstract class AIService {
  /// Send a prompt to the AI and receive a structured response
  Future<AIResponse> sendPrompt(AIRequest request);

  /// Generate a layout from a natural language description
  Future<AIResponse> generateLayout(String description, DesignModel currentModel);

  /// Modify an existing design based on instructions
  Future<AIResponse> modifyDesign(String instructions, DesignModel currentModel);

  /// Generate a new screen
  Future<AIResponse> generateScreen(String description, String screenName);

  /// Check if the AI service is available/configured
  bool get isConfigured;

  /// Get the service status
  String get status;
}

/// Placeholder implementation until AI module is built
class PlaceholderAIService implements AIService {
  @override
  bool get isConfigured => false;

  @override
  String get status => 'AI module not yet implemented. Placeholder active.';

  @override
  Future<AIResponse> sendPrompt(AIRequest request) async {
    return AIResponse(
      success: false,
      message: 'AI functionality is not yet implemented. This is a placeholder.',
      suggestedActions: [],
      modifiedDesign: null,
    );
  }

  @override
  Future<AIResponse> generateLayout(String description, DesignModel currentModel) async {
    return sendPrompt(AIRequest(prompt: description));
  }

  @override
  Future<AIResponse> modifyDesign(String instructions, DesignModel currentModel) async {
    return sendPrompt(AIRequest(prompt: instructions));
  }

  @override
  Future<AIResponse> generateScreen(String description, String screenName) async {
    return sendPrompt(AIRequest(prompt: description));
  }
}
