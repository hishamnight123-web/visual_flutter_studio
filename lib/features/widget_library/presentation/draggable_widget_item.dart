/// Draggable widget item in the library.
/// 
/// Can be dragged onto the canvas or double-clicked to place.
import 'package:flutter/material.dart';
import '../../../core/constants/widget_types.dart';
import '../../../core/theme/app_theme.dart';

class DraggableWidgetItem extends StatelessWidget {
  final WidgetType widgetType;

  const DraggableWidgetItem({
    super.key,
    required this.widgetType,
  });

  @override
  Widget build(BuildContext context) {
    return Draggable<WidgetType>(
      data: widgetType,
      feedback: _buildDragFeedback(),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildItem(),
      ),
      child: GestureDetector(
        onDoubleTap: () => _onDoubleTap(context),
        child: _buildItem(),
      ),
    );
  }

  Widget _buildItem() {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Row(
        children: [
          _getIcon(),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widgetType.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  widgetType.flutterName,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.drag_indicator,
            size: 16,
            color: AppTheme.textMuted,
          ),
        ],
      ),
    );
  }

  Widget _buildDragFeedback() {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: 200,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppTheme.accent, width: 1.5),
        ),
        child: Row(
          children: [
            _getIcon(),
            const SizedBox(width: 10),
            Text(
              widgetType.name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getIcon() {
    IconData iconData;
    switch (widgetType) {
      case WidgetType.container:
        iconData = Icons.check_box_outline_blank;
      case WidgetType.text:
        iconData = Icons.text_fields;
      case WidgetType.button:
        iconData = Icons.smart_button;
      case WidgetType.image:
        iconData = Icons.image;
      case WidgetType.textField:
        iconData = Icons.input;
      case WidgetType.row:
        iconData = Icons.view_week;
      case WidgetType.column:
        iconData = Icons.view_agenda;
      case WidgetType.stack:
        iconData = Icons.layers;
      case WidgetType.appBar:
        iconData = Icons.app_bar;
      case WidgetType.navigationBar:
        iconData = Icons.navigation;
      case WidgetType.drawer:
        iconData = Icons.menu;
      case WidgetType.divider:
        iconData = Icons.horizontal_rule;
      case WidgetType.icon:
        iconData = Icons.insert_emoticon;
    }
    return Icon(iconData, size: 20, color: AppTheme.accent);
  }

  void _onDoubleTap(BuildContext context) {
    // TODO: Place widget at center of visible canvas
    // This will be handled by the canvas interaction system
  }
}
