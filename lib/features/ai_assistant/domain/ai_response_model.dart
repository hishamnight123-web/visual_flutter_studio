/// Model for AI response data.
/// 
/// Encapsulates all information received from the AI service.
/// The AI modifies the Design Model, not Flutter code directly.
import '../../../data_models/design_model.dart';

class AIResponse {
  final bool success;
  final String message;
  final List<String> suggestedActions;
  final DesignModel? modifiedDesign;
  final Map<String, dynamic>? rawResponse;
  final String? error;

  const AIResponse({
    required this.success,
    required this.message,
    this.suggestedActions = const [],
    this.modifiedDesign,
    this.rawResponse,
    this.error,
  });

  factory AIResponse.error(String errorMessage) {
    return AIResponse(
      success: false,
      message: errorMessage,
      error: errorMessage,
    );
  }

  factory AIResponse.success({
    required String message,
    DesignModel? modifiedDesign,
    List<String>? suggestedActions,
  }) {
    return AIResponse(
      success: true,
      message: message,
      modifiedDesign: modifiedDesign,
      suggestedActions: suggestedActions ?? [],
    );
  }
}
