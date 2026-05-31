/// State provider for widget library panel.
/// 
/// Manages selected category and search/filter state.
/// 
/// EXTENSION POINT: Add favorites, recently used, or custom widget categories.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/widget_types.dart';

/// Provider for selected category
final selectedCategoryProvider = StateProvider<String>((ref) => 'Layout');

/// Provider for search query
final widgetSearchProvider = StateProvider<String>((ref) => '');

/// Provider for filtered widget types based on category and search
final filteredWidgetsProvider = Provider<List<WidgetType>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  final search = ref.watch(widgetSearchProvider).toLowerCase();

  var widgets = WidgetType.values.where((w) => w.category == category).toList();

  if (search.isNotEmpty) {
    widgets = widgets.where((w) => 
      w.name.toLowerCase().contains(search) ||
      w.flutterName.toLowerCase().contains(search)
    ).toList();
  }

  return widgets;
});

/// Provider for all available categories
final widgetCategoriesProvider = Provider<List<String>>((ref) {
  return WidgetType.grouped.keys.toList();
});
