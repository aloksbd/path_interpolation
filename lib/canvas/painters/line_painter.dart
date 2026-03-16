import 'dart:math';
import 'package:flutter/material.dart';
import '../../models/line_model.dart';

class LinePainter {
  static void draw(Canvas canvas, Size size, List<LineModel> lines) {
    for (final line in lines) {
      final paint = Paint()
        ..color = _colorForType(line.type)
        ..strokeWidth = 2;

      final x1 = 0.0;
      final y1 = line.y(x1);

      final x2 = size.width;
      final y2 = line.y(x2);

      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
    }
  }

  static Color _colorForType(LineType type) {
    switch (type) {
      case LineType.bestFit:
        return Colors.grey;
      case LineType.projection:
        return Colors.orange;
    }
  }

  void drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint, {
    double dashWidth = 5,
    double gapWidth = 5,
  }) {
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    final length = sqrt(dx * dx + dy * dy);
    final dashCount = (length / (dashWidth + gapWidth)).floor();
    final dashDx = dx / length * dashWidth;
    final dashDy = dy / length * dashWidth;
    final gapDx = dx / length * gapWidth;
    final gapDy = dy / length * gapWidth;

    var x = start.dx;
    var y = start.dy;

    for (int i = 0; i < dashCount; i++) {
      final xEnd = x + dashDx;
      final yEnd = y + dashDy;
      canvas.drawLine(Offset(x, y), Offset(xEnd, yEnd), paint);
      x += dashDx + gapDx;
      y += dashDy + gapDy;
    }
  }
}
