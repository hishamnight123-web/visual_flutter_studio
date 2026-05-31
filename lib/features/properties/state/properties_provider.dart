/// State provider for properties panel.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data_models/widget_node.dart';

/// Provider for the currently edited property values (before applying)
final propertyEditStateProvider = StateProvider<Map<String, dynamic>>((ref) => const {});

/// Provider for property validation errors
final propertyValidationProvider = StateProvider<Map<String, String?>>((ref) => const {});

/// Actions for property management
class PropertyActions {
  final WidgetRef ref;

  PropertyActions(this.ref);

  void updateProperty(String key, dynamic value) {
    final current = Map<String, dynamic>.from(ref.read(propertyEditStateProvider));
    current[key] = value;
    ref.read(propertyEditStateProvider.notifier).state = current;
  }

  void applyChanges(String nodeId) {
    final edits = ref.read(propertyEditStateProvider);
    if (edits.isEmpty) return;
  }

  void resetChanges() {
    ref.read(propertyEditStateProvider.notifier).state = {};
  }
}
