/// Left sidebar widget library panel.
/// 
/// Displays categorized widgets that can be dragged onto the canvas.
/// Supports search and category filtering.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../state/widget_library_provider.dart';
import 'widget_category_item.dart';
import 'draggable_widget_item.dart';

class WidgetLibraryPanel extends ConsumerWidget {
  const WidgetLibraryPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(widgetCategoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final searchQuery = ref.watch(widgetSearchProvider);
    final filteredWidgets = ref.watch(filteredWidgetsProvider);

    return Container(
      color: AppTheme.sidebarBackground,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppTheme.border),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Widget Library',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  onChanged: (value) {
                    ref.read(widgetSearchProvider.notifier).state = value;
                  },
                  decoration: InputDecoration(
                    hintText: 'Search widgets...',
                    prefixIcon: const Icon(Icons.search, size: 18),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(color: AppTheme.border),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Categories
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      ref.read(selectedCategoryProvider.notifier).state = category;
                    },
                    padding: EdgeInsets.zero,
                    labelStyle: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                );
              },
            ),
          ),
          Divider(height: 1, color: AppTheme.border),
          // Widget List
          Expanded(
            child: filteredWidgets.isEmpty
                ? Center(
                    child: Text(
                      'No widgets found',
                      style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: filteredWidgets.length,
                    itemBuilder: (context, index) {
                      return DraggableWidgetItem(
                        widgetType: filteredWidgets[index],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
