/// Custom painter for canvas background grid.
/// 
/// Draws a dot grid pattern that scales with zoom level.
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';

class CanvasGridPainter extends CustomPainter {
  final double scale;
  final Offset offset;

  CanvasGridPainter({required this.scale, required this.offset});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.gridDot
      ..strokeWidth = 1.0;

    final gridSize = AppConstants.gridSize * scale;
    final dotSize = 1.5 * scale.clamp(0.5, 2.0);

    // Calculate visible grid range
    final startX = (offset.dx % gridSize) - gridSize;
    final startY = (offset.dy % gridSize) - gridSize;

    for (double x = startX; x < size.width; x += gridSize) {
      for (double y = startY; y < size.height; y += gridSize) {
        canvas.drawCircle(Offset(x, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CanvasGridPainter oldDelegate) {
    return oldDelegate.scale != scale || oldDelegate.offset != offset;
  }
}
