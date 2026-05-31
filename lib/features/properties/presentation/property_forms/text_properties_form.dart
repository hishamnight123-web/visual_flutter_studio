import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data_models/widget_node.dart';
import '../../../../providers/project_provider.dart';
import '../property_field_factory.dart';

class TextPropertiesForm extends ConsumerWidget {
  final WidgetNode node;
  const TextPropertiesForm({super.key, required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection('Content', [
            PropertyFieldFactory.createField(label: 'Text', value: node.properties['text'] ?? 'Text', onChanged: (v) => _updateProperty(ref, 'text', v)),
          ]),
          _buildSection('Style', [
            PropertyFieldFactory.createField(label: 'Font Size', value: node.properties['fontSize'] ?? 16.0, onChanged: (v) => _updateProperty(ref, 'fontSize', v)),
            PropertyFieldFactory.createField(label: 'Color', value: node.properties['color'] ?? '#FF000000', onChanged: (v) => _updateProperty(ref, 'color', v)),
            PropertyFieldFactory.createField(label: 'Font Weight', value: node.properties['fontWeight'] ?? 'normal', onChanged: (v) => _updateProperty(ref, 'fontWeight', v)),
            PropertyFieldFactory.createField(label: 'Text Align', value: node.properties['textAlign'] ?? 'left', onChanged: (v) => _updateProperty(ref, 'textAlign', v)),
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
