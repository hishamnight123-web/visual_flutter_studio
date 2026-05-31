import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data_models/widget_node.dart';
import '../../../../providers/project_provider.dart';
import '../property_field_factory.dart';

class ImagePropertiesForm extends ConsumerWidget {
  final WidgetNode node;
  const ImagePropertiesForm({super.key, required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection('Source', [
            PropertyFieldFactory.createField(label: 'Source Type', value: node.properties['sourceType'] ?? 'network', onChanged: (v) => _updateProperty(ref, 'sourceType', v)),
            PropertyFieldFactory.createField(label: 'Image URL', value: node.properties['url'] ?? '', onChanged: (v) => _updateProperty(ref, 'url', v)),
          ]),
          _buildSection('Layout', [
            PropertyFieldFactory.createField(label: 'Width', value: node.size.width, onChanged: (v) => _updateSize(ref, width: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'Height', value: node.size.height, onChanged: (v) => _updateSize(ref, height: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'Fit', value: node.properties['fit'] ?? 'cover', onChanged: (v) => _updateProperty(ref, 'fit', v)),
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
