/// Resize handles for selected nodes.
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';

class ResizeHandles extends StatelessWidget {
  final Rect nodeBounds;
  final ValueChanged<ResizeHandle> onResizeStart;
  final ValueChanged<Offset> onResizeUpdate;
  final VoidCallback onResizeEnd;

  const ResizeHandles({
    super.key,
    required this.nodeBounds,
    required this.onResizeStart,
    required this.onResizeUpdate,
    required this.onResizeEnd,
  });

  @override
  Widget build(BuildContext context) {
    final handleSize = AppConstants.resizeHandleSize;
    final halfHandle = handleSize / 2;

    return Stack(
      children: [
        // Corner handles
        _buildHandle(
          position: Offset(nodeBounds.left - halfHandle, nodeBounds.top - halfHandle),
          cursor: SystemMouseCursors.resizeUpLeftDownRight,
          handle: ResizeHandle.topLeft,
        ),
        _buildHandle(
          position: Offset(nodeBounds.right - halfHandle, nodeBounds.top - halfHandle),
          cursor: SystemMouseCursors.resizeUpRightDownLeft,
          handle: ResizeHandle.topRight,
        ),
        _buildHandle(
          position: Offset(nodeBounds.left - halfHandle, nodeBounds.bottom - halfHandle),
          cursor: SystemMouseCursors.resizeUpRightDownLeft,
          handle: ResizeHandle.bottomLeft,
        ),
        _buildHandle(
          position: Offset(nodeBounds.right - halfHandle, nodeBounds.bottom - halfHandle),
          cursor: SystemMouseCursors.resizeUpLeftDownRight,
          handle: ResizeHandle.bottomRight,
        ),
        // Edge handles
        _buildHandle(
          position: Offset(nodeBounds.center.dx - halfHandle, nodeBounds.top - halfHandle),
          cursor: SystemMouseCursors.resizeUpDown,
          handle: ResizeHandle.top,
        ),
        _buildHandle(
          position: Offset(nodeBounds.center.dx - halfHandle, nodeBounds.bottom - halfHandle),
          cursor: SystemMouseCursors.resizeUpDown,
          handle: ResizeHandle.bottom,
        ),
        _buildHandle(
          position: Offset(nodeBounds.left - halfHandle, nodeBounds.center.dy - halfHandle),
          cursor: SystemMouseCursors.resizeLeftRight,
          handle: ResizeHandle.left,
        ),
        _buildHandle(
          position: Offset(nodeBounds.right - halfHandle, nodeBounds.center.dy - halfHandle),
          cursor: SystemMouseCursors.resizeLeftRight,
          handle: ResizeHandle.right,
        ),
      ],
    );
  }

  Widget _buildHandle({
    required Offset position,
    required MouseCursor cursor,
    required ResizeHandle handle,
  }) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: MouseRegion(
        cursor: cursor,
        child: GestureDetector(
          onPanStart: (_) => onResizeStart(handle),
          onPanUpdate: (details) => onResizeUpdate(details.delta),
          onPanEnd: (_) => onResizeEnd(),
          child: Container(
            width: AppConstants.resizeHandleSize,
            height: AppConstants.resizeHandleSize,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: Border.all(color: AppTheme.nodeResizeHandle, width: 1.5),
              shape: BoxShape.rectangle,
            ),
          ),
        ),
      ),
    );
  }
}

enum ResizeHandle {
  topLeft, top, topRight,
  left, right,
  bottomLeft, bottom, bottomRight,
}
