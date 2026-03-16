import 'dart:ui';

class EndClipBuilder {
  static Path buildClip({
    required Offset endPoint,
    required Offset tangent,
    required Offset lastCenter,
  }) {
    // normalize tangent
    final dir = tangent / tangent.distance;

    // perpendicular vector
    final normal = Offset(-dir.dy, dir.dx);

    // determine which side keeps the circle
    final toCenter = lastCenter - endPoint;
    final keepSide = (toCenter.dx * dir.dx + toCenter.dy * dir.dy) < 0
        ? -dir
        : dir;

    final large = 5000.0;

    final p1 = endPoint + normal * large;
    final p2 = endPoint - normal * large;

    final p3 = p2 + keepSide * large;
    final p4 = p1 + keepSide * large;

    return Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(p3.dx, p3.dy)
      ..lineTo(p4.dx, p4.dy)
      ..close();
  }
}
