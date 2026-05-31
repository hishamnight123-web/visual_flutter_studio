/// Right sidebar properties panel.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/widget_types.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data_models/widget_node.dart';
import '../../../providers/project_provider.dart';
import '../../../providers/selection_provider.dart';
import 'property_field_factory.dart';
import 'property_forms/button_properties_form.dart';
import 'property_forms/container_properties_form.dart';
import 'property_forms/text_properties_form.dart';
import 'property_forms/image_properties_form.dart';
import 'property_forms/textfield_properties_form.dart';
import 'property_forms/generic_properties_form.dart';

class PropertiesPanel extends ConsumerWidget {
  const PropertiesPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedNodeId = ref.watch(selectedNodeIdProvider);
    final screen = ref.watch(activeScreenProvider);
    final node = selectedNodeId != null ? screen?.getNode(selectedNodeId) : null;

    return Container(
      color: AppTheme.sidebarBackground,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppTheme.border))),
            child: Row(
              children: [
                Text('Properties', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                if (node != null)
                  Text(node.type.flutterName, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
          Expanded(
            child: node == null ? _buildEmptyState() : _buildPropertyForm(context, ref, node),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.touch_app_outlined, size: 32, color: AppTheme.textMuted),
          const SizedBox(height: 8),
          Text('Select a widget to edit properties', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
        ],
      ),
    );
  }

  Widget _buildPropertyForm(BuildContext context, WidgetRef ref, WidgetNode node) {
    switch (node.type) {
      case WidgetType.container:
        return ContainerPropertiesForm(node: node);
      case WidgetType.text:
        return TextPropertiesForm(node: node);
      case WidgetType.button:
        return ButtonPropertiesForm(node: node);
      case WidgetType.image:
        return ImagePropertiesForm(node: node);
      case WidgetType.textField:
        return TextFieldPropertiesForm(node: node);
      default:
        return GenericPropertiesForm(node: node);
    }
  }
}
