/// Resizable sidebar divider widget.
/// 
/// Allows users to drag and resize the left/right sidebars.
import 'package:flutter/material.dart';

class SidebarResizer extends StatefulWidget {
  final double initialWidth;
  final double minWidth;
  final double maxWidth;
  final ValueChanged<double> onWidthChanged;
  final bool isLeft;

  const SidebarResizer({
    super.key,
    required this.initialWidth,
    required this.minWidth,
    required this.maxWidth,
    required this.onWidthChanged,
    this.isLeft = true,
  });

  @override
  State<SidebarResizer> createState() => _SidebarResizerState();
}

class _SidebarResizerState extends State<SidebarResizer> {
  bool _isHovering = false;
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeLeftRight,
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onPanStart: (_) => setState(() => _isDragging = true),
        onPanEnd: (_) => setState(() => _isDragging = false),
        onPanUpdate: (details) {
          final delta = widget.isLeft ? details.delta.dx : -details.delta.dx;
          final newWidth = widget.initialWidth + delta;
          widget.onWidthChanged(newWidth.clamp(widget.minWidth, widget.maxWidth));
        },
        child: Container(
          width: 4,
          color: _isDragging || _isHovering
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          child: Center(
            child: Container(
              width: 1,
              color: _isDragging || _isHovering
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
            ),
          ),
        ),
      ),
    );
  }
}
