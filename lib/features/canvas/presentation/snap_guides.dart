/// Renders snap guides during drag operations.
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/canvas_snapping_engine.dart';

class SnapGuidesOverlay extends StatelessWidget {
  final List<SnapGuide> guides;

  const SnapGuidesOverlay({
    super.key,
    required this.guides,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _SnapGuidesPainter(guides),
    );
  }
}

class _SnapGuidesPainter extends CustomPainter {
  final List<SnapGuide> guides;

  _SnapGuidesPainter(this.guides);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.nodeSnapGuide
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    for (final guide in guides) {
      canvas.drawLine(guide.start, guide.end, paint);

      // Draw small perpendicular ticks
      if (guide.isHorizontal) {
        canvas.drawLine(
          Offset(guide.start.dx, guide.start.dy - 4),
          Offset(guide.start.dx, guide.start.dy + 4),
          paint,
        );
        canvas.drawLine(
          Offset(guide.end.dx, guide.end.dy - 4),
          Offset(guide.end.dx, guide.end.dy + 4),
          paint,
        );
      } else {
        canvas.drawLine(
          Offset(guide.start.dx - 4, guide.start.dy),
          Offset(guide.start.dx + 4, guide.start.dy),
          paint,
        );
        canvas.drawLine(
          Offset(guide.end.dx - 4, guide.end.dy),
          Offset(guide.end.dx + 4, guide.end.dy),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
