import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data_models/widget_node.dart';
import '../../../../providers/project_provider.dart';
import '../property_field_factory.dart';

class ButtonPropertiesForm extends ConsumerWidget {
  final WidgetNode node;
  const ButtonPropertiesForm({super.key, required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection('Content', [
            PropertyFieldFactory.createField(label: 'Button Text', value: node.properties['text'] ?? 'Button', onChanged: (v) => _updateProperty(ref, 'text', v)),
          ]),
          _buildSection('Style', [
            PropertyFieldFactory.createField(label: 'Background Color', value: node.properties['color'] ?? '#FF6200EE', onChanged: (v) => _updateProperty(ref, 'color', v)),
            PropertyFieldFactory.createField(label: 'Text Color', value: node.properties['textColor'] ?? '#FFFFFFFF', onChanged: (v) => _updateProperty(ref, 'textColor', v)),
            PropertyFieldFactory.createField(label: 'Border Radius', value: node.properties['borderRadius'] ?? 8.0, onChanged: (v) => _updateProperty(ref, 'borderRadius', v)),
            PropertyFieldFactory.createField(label: 'Font Size', value: node.properties['fontSize'] ?? 14.0, onChanged: (v) => _updateProperty(ref, 'fontSize', v)),
            PropertyFieldFactory.createField(label: 'Padding', value: node.properties['padding'] ?? 16.0, onChanged: (v) => _updateProperty(ref, 'padding', v)),
          ]),
          _buildSection('Layout', [
            PropertyFieldFactory.createField(label: 'Width', value: node.size.width, onChanged: (v) => _updateSize(ref, width: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'Height', value: node.size.height, onChanged: (v) => _updateSize(ref, height: v?.toDouble())),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 8, bottom: 8), child: Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))),
      ...children,
      const Divider(),
    ]);
  }

  void _updateProperty(WidgetRef ref, String key, dynamic value) {
    ref.read(designModelProvider.notifier).updateNodeProperty(node.id, key, value);
  }

  void _updateSize(WidgetRef ref, {double? width, double? height}) {
    ref.read(designModelProvider.notifier).resizeNode(node.id, Size(width ?? node.size.width, height ?? node.size.height));
  }
}
