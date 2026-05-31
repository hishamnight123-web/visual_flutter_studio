/// Category item for widget library (used in alternative layouts).
/// 
/// EXTENSION POINT: Add expandable categories with sub-items.
import 'package:flutter/material.dart';

class WidgetCategoryItem extends StatelessWidget {
  final String category;
  final bool isSelected;
  final VoidCallback onTap;

  const WidgetCategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      selected: isSelected,
      title: Text(category),
      onTap: onTap,
    );
  }
}
