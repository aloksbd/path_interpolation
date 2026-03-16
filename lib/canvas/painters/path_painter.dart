import 'package:flutter/material.dart';

class PathPainter {
  static void draw(Canvas canvas, Path path) {
    final paint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawPath(path, paint);
  }
}
