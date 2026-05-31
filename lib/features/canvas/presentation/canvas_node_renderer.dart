/// Renders a widget node on the canvas.
import 'package:flutter/material.dart';
import '../../../core/constants/widget_types.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/json_helpers.dart';
import '../../../data_models/widget_node.dart';

class CanvasNodeRenderer extends StatelessWidget {
  final WidgetNode node;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onDoubleTap;
  final ValueChanged<Offset>? onDragStart;
  final ValueChanged<Offset>? onDragUpdate;
  final VoidCallback? onDragEnd;

  const CanvasNodeRenderer({
    super.key,
    required this.node,
    required this.isSelected,
    required this.onTap,
    this.onDoubleTap,
    this.onDragStart,
    this.onDragUpdate,
    this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: node.position.dx,
      top: node.position.dy,
      width: node.size.width,
      height: node.size.height,
      child: GestureDetector(
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        onPanStart: onDragStart != null
            ? (details) => onDragStart!(details.localPosition)
            : null,
        onPanUpdate: onDragUpdate != null
            ? (details) => onDragUpdate!(details.delta)
            : null,
        onPanEnd: onDragEnd != null ? (_) => onDragEnd!() : null,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? AppTheme.nodeBorderSelected : Colors.transparent,
              width: 2,
            ),
          ),
          child: _buildNodeContent(),
        ),
      ),
    );
  }

  Widget _buildNodeContent() {
    switch (node.type) {
      case WidgetType.container:
        return _buildContainer();
      case WidgetType.text:
        return _buildText();
      case WidgetType.button:
        return _buildButton();
      case WidgetType.image:
        return _buildImage();
      case WidgetType.textField:
        return _buildTextField();
      case WidgetType.row:
        return _buildRow();
      case WidgetType.column:
        return _buildColumn();
      case WidgetType.stack:
        return _buildStack();
      default:
        return _buildGeneric();
    }
  }

  Widget _buildContainer() {
    final color = JsonHelpers.colorFromHex(node.properties['color'] as String?) ?? Colors.white;
    final borderRadius = (node.properties['borderRadius'] as num?)?.toDouble() ?? 0;

    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppTheme.borderLight),
      ),
    );
  }

  Widget _buildText() {
    final text = node.properties['text'] as String? ?? 'Text';
    final fontSize = (node.properties['fontSize'] as num?)?.toDouble() ?? 16;
    final color = JsonHelpers.colorFromHex(node.properties['color'] as String?) ?? Colors.black;
    final textAlign = _parseTextAlign(node.properties['textAlign'] as String?);

    return Container(
      width: node.size.width,
      height: node.size.height,
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(fontSize: fontSize, color: color),
        textAlign: textAlign,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildButton() {
    final text = node.properties['text'] as String? ?? 'Button';
    final color = JsonHelpers.colorFromHex(node.properties['color'] as String?) ?? AppTheme.accent;
    final textColor = JsonHelpers.colorFromHex(node.properties['textColor'] as String?) ?? Colors.white;
    final borderRadius = (node.properties['borderRadius'] as num?)?.toDouble() ?? 8;

    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(color: textColor, fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildImage() {
    final fit = _parseBoxFit(node.properties['fit'] as String?);

    return Container(
      width: node.size.width,
      height: node.size.height,
      color: Colors.grey[200],
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.image, size: 32, color: Colors.grey[400]),
          if (node.properties['url'] != null && (node.properties['url'] as String).isNotEmpty)
            Image.network(
              node.properties['url'] as String,
              width: node.size.width,
              height: node.size.height,
              fit: fit,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField() {
    final hintText = node.properties['hintText'] as String? ?? 'Enter text...';
    final borderRadius = (node.properties['borderRadius'] as num?)?.toDouble() ?? 8;
    final filled = node.properties['filled'] as bool? ?? false;
    final fillColor = JsonHelpers.colorFromHex(node.properties['fillColor'] as String?);

    return Container(
      width: node.size.width,
      height: node.size.height,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: filled ? fillColor : Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppTheme.border),
      ),
      alignment: Alignment.centerLeft,
      child: Text(
        hintText,
        style: TextStyle(color: Colors.grey[500], fontSize: 14),
      ),
    );
  }

  Widget _buildRow() {
    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.borderLight, style: BorderStyle.solid),
        color: Colors.blue.withOpacity(0.05),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.view_week, size: 16, color: Colors.blue.withOpacity(0.3)),
          const SizedBox(width: 4),
          Text('Row', style: TextStyle(fontSize: 11, color: Colors.blue.withOpacity(0.5))),
        ],
      ),
    );
  }

  Widget _buildColumn() {
    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.borderLight, style: BorderStyle.solid),
        color: Colors.green.withOpacity(0.05),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.view_agenda, size: 16, color: Colors.green.withOpacity(0.3)),
          const SizedBox(height: 4),
          Text('Column', style: TextStyle(fontSize: 11, color: Colors.green.withOpacity(0.5))),
        ],
      ),
    );
  }

  Widget _buildStack() {
    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.borderLight, style: BorderStyle.solid),
        color: Colors.purple.withOpacity(0.05),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.layers, size: 16, color: Colors.purple.withOpacity(0.3)),
          Positioned(
            bottom: 4,
            child: Text('Stack', style: TextStyle(fontSize: 11, color: Colors.purple.withOpacity(0.5))),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneric() {
    return Container(
      width: node.size.width,
      height: node.size.height,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border.all(color: AppTheme.borderLight),
      ),
      alignment: Alignment.center,
      child: Text(
        node.type.name,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
    );
  }

  TextAlign _parseTextAlign(String? value) {
    switch (value) {
      case 'center': return TextAlign.center;
      case 'right': return TextAlign.right;
      case 'justify': return TextAlign.justify;
      default: return TextAlign.left;
    }
  }

  BoxFit _parseBoxFit(String? value) {
    switch (value) {
      case 'contain': return BoxFit.contain;
      case 'fill': return BoxFit.fill;
      case 'fitWidth': return BoxFit.fitWidth;
      case 'fitHeight': return BoxFit.fitHeight;
      case 'none': return BoxFit.none;
      case 'scaleDown': return BoxFit.scaleDown;
      default: return BoxFit.cover;
    }
  }
}
