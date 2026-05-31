/// Code view screen for displaying generated Flutter code.
/// 
/// FUTURE IMPLEMENTATION: Add syntax highlighting, copy button, line numbers.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../state/generator_provider.dart';

class CodeViewScreen extends ConsumerWidget {
  const CodeViewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(generatedCodeProvider);
    final state = ref.watch(generatorStateProvider);

    return Container(
      color: const Color(0xFF1E1E1E), // Dark code background
      child: Column(
        children: [
          // Toolbar
          Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF252526),
              border: Border(bottom: BorderSide(color: AppTheme.borderDark)),
            ),
            child: Row(
              children: [
                Text(
                  'Generated Flutter Code',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                if (state.isGenerating)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  TextButton.icon(
                    onPressed: () {
                      // FUTURE: Copy to clipboard
                    },
                    icon: const Icon(Icons.copy, size: 14),
                    label: const Text('Copy', style: TextStyle(fontSize: 12)),
                  ),
              ],
            ),
          ),

          // Code Area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: SelectableText(
                code,
                style: const TextStyle(
                  fontFamily: 'Consolas',
                  fontSize: 13,
                  color: Color(0xFFD4D4D4),
                  height: 1.5,
                ),
              ),
            ),
          ),

          // Status Bar
          Container(
            height: 24,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF007ACC),
            ),
            child: Row(
              children: [
                Text(
                  state.error ?? 'Code generation: Placeholder mode',
                  style: const TextStyle(fontSize: 11, color: Colors.white),
                ),
                const Spacer(),
                if (state.lastGenerated != null)
                  Text(
                    'Last updated: ${_formatTime(state.lastGenerated!)}',
                    style: const TextStyle(fontSize: 11, color: Colors.white70),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, "0")}:${time.minute.toString().padLeft(2, "0")}:${time.second.toString().padLeft(2, "0")}';
  }
}
