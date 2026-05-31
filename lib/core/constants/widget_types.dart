/// Defines all supported widget types in Visual Flutter Studio.
/// 
/// This enum serves as the single source of truth for widget identification
/// across the entire application. Future widget types should be added here.
/// 
/// EXTENSION POINT: Add new widget types here when expanding the widget library.
enum WidgetType {
  container('Container', 'Layout'),
  text('Text', 'Text'),
  button('ElevatedButton', 'Buttons'),
  image('Image', 'Media'),
  textField('TextField', 'Input'),
  row('Row', 'Layout'),
  column('Column', 'Layout'),
  stack('Stack', 'Layout'),
  appBar('AppBar', 'Navigation'),
  navigationBar('NavigationBar', 'Navigation'),
  drawer('Drawer', 'Navigation'),
  divider('Divider', 'Layout'),
  icon('Icon', 'Media');

  final String flutterName;
  final String category;

  const WidgetType(this.flutterName, this.category);

  /// Get all widget types grouped by category
  static Map<String, List<WidgetType>> get grouped {
    final map = <String, List<WidgetType>>{};
    for (final type in values) {
      map.putIfAbsent(type.category, () => []).add(type);
    }
    return map;
  }

  /// Get default properties for a widget type
  /// 
  /// EXTENSION POINT: Define default properties for new widget types here.
  Map<String, dynamic> get defaultProperties {
    switch (this) {
      case WidgetType.container:
        return {
          'color': '#FFFFFFFF',
          'width': 200.0,
          'height': 100.0,
          'borderRadius': 0.0,
          'padding': 16.0,
        };
      case WidgetType.text:
        return {
          'text': 'Text',
          'fontSize': 16.0,
          'color': '#FF000000',
          'fontWeight': 'normal',
          'textAlign': 'left',
        };
      case WidgetType.button:
        return {
          'text': 'Button',
          'color': '#FF6200EE',
          'textColor': '#FFFFFFFF',
          'borderRadius': 8.0,
          'fontSize': 14.0,
          'padding': 16.0,
        };
      case WidgetType.image:
        return {
          'sourceType': 'network',
          'url': '',
          'width': 200.0,
          'height': 200.0,
          'fit': 'cover',
        };
      case WidgetType.textField:
        return {
          'hintText': 'Enter text...',
          'labelText': '',
          'borderRadius': 8.0,
          'filled': false,
          'fillColor': '#FFF5F5F5',
        };
      case WidgetType.row:
        return {
          'mainAxisAlignment': 'start',
          'crossAxisAlignment': 'center',
          'mainAxisSize': 'max',
          'spacing': 8.0,
        };
      case WidgetType.column:
        return {
          'mainAxisAlignment': 'start',
          'crossAxisAlignment': 'center',
          'mainAxisSize': 'max',
          'spacing': 8.0,
        };
      case WidgetType.stack:
        return {
          'alignment': 'topLeft',
          'fit': 'loose',
        };
      case WidgetType.appBar:
        return {
          'title': 'App Bar',
          'backgroundColor': '#FF6200EE',
          'titleColor': '#FFFFFFFF',
          'elevation': 4.0,
        };
      case WidgetType.navigationBar:
        return {
          'backgroundColor': '#FFFFFFFF',
          'selectedColor': '#FF6200EE',
          'unselectedColor': '#FF757575',
          'elevation': 8.0,
        };
      case WidgetType.drawer:
        return {
          'backgroundColor': '#FFFFFFFF',
          'width': 304.0,
        };
      case WidgetType.divider:
        return {
          'color': '#FFE0E0E0',
          'thickness': 1.0,
          'indent': 0.0,
          'endIndent': 0.0,
        };
      case WidgetType.icon:
        return {
          'icon': ' Icons.add',
          'color': '#FF000000',
          'size': 24.0,
        };
    }
  }

  /// Check if this widget type can contain children
  bool get canHaveChildren {
    return this == WidgetType.container ||
        this == WidgetType.row ||
        this == WidgetType.column ||
        this == WidgetType.stack ||
        this == WidgetType.drawer;
  }

  /// Check if this widget type supports actions
  bool get supportsActions {
    return this == WidgetType.button ||
        this == WidgetType.textField ||
        this == WidgetType.icon;
  }
}
