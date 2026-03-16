import 'package:flutter/material.dart';

class CirclePainter {
  static void draw(Canvas canvas, List<Offset> centers, Path endClip) {
    final double radius = 12;
    if (centers.isEmpty) return;

    final paint = Paint()
      ..color = Colors.black.withAlpha(30)
      ..style = PaintingStyle.fill;

    // Draw all circles except last
    for (int i = 0; i < centers.length; i++) {
      canvas.drawCircle(centers[i], radius, paint);
    }
  }

  static void drawFull(Canvas canvas, List<Offset> centers, double r) {
    final paint = Paint()..color = Colors.black.withAlpha(30);

    for (final c in centers) {
      canvas.drawCircle(c, r, paint);
    }
  }

  static void drawTail(Canvas canvas, Offset center, double r, Path clip) {
    canvas.save();

    canvas.clipPath(clip);

    canvas.drawCircle(center, r, Paint()..color = Colors.black.withAlpha(30));

    canvas.restore();
  }
}
