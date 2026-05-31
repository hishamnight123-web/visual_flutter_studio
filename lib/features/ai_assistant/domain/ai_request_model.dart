/// Model for AI request data.
/// 
/// Encapsulates all information sent to the AI service.
class AIRequest {
  final String prompt;
  final String? context;
  final Map<String, dynamic>? metadata;
  final String? targetScreenId;
  final String? targetNodeId;

  const AIRequest({
    required this.prompt,
    this.context,
    this.metadata,
    this.targetScreenId,
    this.targetNodeId,
  });

  Map<String, dynamic> toJson() {
    return {
      'prompt': prompt,
      'context': context,
      'metadata': metadata,
      'targetScreenId': targetScreenId,
      'targetNodeId': targetNodeId,
    };
  }
}
