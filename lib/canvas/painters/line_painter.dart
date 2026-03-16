import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shrig_test/models/drawable_line_model.dart';

class LinePainter {
  static void draw(Canvas canvas, Size size, List<DrawableLineModel> lines) {
    for (final line in lines) {
      final paint = Paint()
        ..color = _colorForType(line.type)
        ..strokeWidth = line.type == LineType.bestFit ? 2 : 1;

      _drawDashedLine(canvas, line.start, line.end, paint);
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

  static void _drawDashedLine(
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
