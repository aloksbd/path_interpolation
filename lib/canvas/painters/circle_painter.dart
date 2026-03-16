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

  static void drawCircleShiftedAlongPath(
    Canvas canvas,
    Path path,
    double pathLength, // end of the path
    double radius,
    Offset center, // base offset
  ) {
    final metric = path.computeMetrics().first;
    final paint = Paint()
      ..color = Colors.black.withAlpha(30)
      ..style = PaintingStyle.fill;

    // Get tangent at the pathLength (end of path)
    final tangent = metric.getTangentForOffset(pathLength);
    if (tangent == null) return;

    final pathEnd = tangent.position;
    final dir = tangent.vector; // direction of path at the end
    final normal = Offset(-dir.dy, dir.dx); // perpendicular

    const large = 10000.0;

    // Build clipping rectangle along path's tangent at the path end
    final clipPath = Path()
      ..moveTo(pathEnd.dx + normal.dx * large, pathEnd.dy + normal.dy * large)
      ..lineTo(pathEnd.dx - normal.dx * large, pathEnd.dy - normal.dy * large)
      ..lineTo(
        pathEnd.dx - normal.dx * large - dir.dx * large,
        pathEnd.dy - normal.dy * large - dir.dy * large,
      )
      ..lineTo(
        pathEnd.dx + normal.dx * large - dir.dx * large,
        pathEnd.dy + normal.dy * large - dir.dy * large,
      )
      ..close();

    // Shift the circle along the path by `shiftDistance`
    final shiftVector = dir.distance == 0
        ? Offset.zero
        : (dir / dir.distance) * 12;

    final circleCenter = center + shiftVector;

    // Shift the clip path to match the circle's new center
    final transformedClip = clipPath.shift(circleCenter - pathEnd);

    canvas.save();
    canvas.clipPath(transformedClip);

    // Draw the circle at the shifted center
    canvas.drawCircle(circleCenter, radius, paint);

    canvas.restore();
  }
}
