import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data_models/widget_node.dart';
import '../../../../providers/project_provider.dart';
import '../property_field_factory.dart';

class GenericPropertiesForm extends ConsumerWidget {
  final WidgetNode node;
  const GenericPropertiesForm({super.key, required this.node});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSection('Properties', [
            ...node.properties.entries.map((entry) => PropertyFieldFactory.createField(label: entry.key, value: entry.value, onChanged: (v) => _updateProperty(ref, entry.key, v))),
          ]),
          _buildSection('Layout', [
            PropertyFieldFactory.createField(label: 'Width', value: node.size.width, onChanged: (v) => _updateSize(ref, width: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'Height', value: node.size.height, onChanged: (v) => _updateSize(ref, height: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'X Position', value: node.position.dx, onChanged: (v) => _updatePosition(ref, dx: v?.toDouble())),
            PropertyFieldFactory.createField(label: 'Y Position', value: node.position.dy, onChanged: (v) => _updatePosition(ref, dy: v?.toDouble())),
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

  void _updatePosition(WidgetRef ref, {double? dx, double? dy}) {
    ref.read(designModelProvider.notifier).moveNode(node.id, Offset(dx ?? node.position.dx, dy ?? node.position.dy));
  }
}
