/// AI Assistant panel in the right sidebar.
/// 
/// Provides a chat-like interface for AI interactions.
/// 
/// FUTURE IMPLEMENTATION: Add streaming responses, code preview, action buttons.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../state/ai_provider.dart';

class AIPanel extends ConsumerWidget {
  const AIPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aiPanelStateProvider);
    final controller = TextEditingController();

    return Container(
      color: AppTheme.sidebarBackground,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            child: Row(
              children: [
                Icon(Icons.auto_fix_high, size: 18, color: AppTheme.accent),
                const SizedBox(width: 8),
                Text(
                  'AI Assistant',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Placeholder',
                    style: TextStyle(fontSize: 10, color: Colors.orange[700]),
                  ),
                ),
              ],
            ),
          ),

          // Response Area
          Expanded(
            child: _buildResponseArea(state),
          ),

          // Input Area
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.border)),
            ),
            child: Column(
              children: [
                // Suggestion Chips
                if (state.suggestions.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    children: state.suggestions.map((s) => ActionChip(
                      label: Text(s, style: const TextStyle(fontSize: 11)),
                      onPressed: () {
                        controller.text = s;
                      },
                      padding: EdgeInsets.zero,
                    )).toList(),
                  ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: 'Ask AI to generate or modify...',
                          isDense: true,
                          suffixIcon: state.isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                )
                              : IconButton(
                                  icon: const Icon(Icons.send, size: 18),
                                  onPressed: () {
                                    if (controller.text.isNotEmpty) {
                                      ref.read(aiPanelStateProvider.notifier).sendPrompt(controller.text);
                                      controller.clear();
                                    }
                                  },
                                ),
                        ),
                        onSubmitted: (value) {
                          if (value.isNotEmpty) {
                            ref.read(aiPanelStateProvider.notifier).sendPrompt(value);
                            controller.clear();
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponseArea(AIPanelState state) {
    if (state.isLoading && state.currentResponse == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text('AI is thinking...', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
          ],
        ),
      );
    }

    if (state.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 32, color: Colors.red[300]),
              const SizedBox(height: 8),
              Text(
                state.error!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
              ),
            ],
          ),
        ),
      );
    }

    if (state.currentResponse == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_fix_high, size: 32, color: AppTheme.textMuted),
              const SizedBox(height: 8),
              Text(
                'AI Assistant will help you generate layouts, screens, and widgets.

This module is a placeholder for future implementation.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
              ),
              const SizedBox(height: 16),
              Text(
                'Example prompts:
• Create a login screen
• Add a navigation bar
• Make this button blue',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Text(state.currentResponse!),
    );
  }
}
