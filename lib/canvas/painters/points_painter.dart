import 'package:flutter/material.dart';
import '../../models/point_model.dart';

class PointsPainter {
  static void draw(Canvas canvas, List<PointModel> points) {
    for (final p in points) {
      final paint = Paint()
        ..color = _colorForType(p.type).withAlpha(150)
        ..style = PaintingStyle.fill;

      final radius = p.type == PointType.projection ? 6.0 : 12.0;
      canvas.drawCircle(p.position, radius, paint);
    }
  }

  static Color _colorForType(PointType type) {
    switch (type) {
      case PointType.candidate:
        return Colors.red;
      case PointType.p2:
        return Colors.green;
      case PointType.path:
        return Colors.blue;
      case PointType.reduced:
        return Colors.teal;
      case PointType.projection:
        return Colors.purple;
    }
  }
}
