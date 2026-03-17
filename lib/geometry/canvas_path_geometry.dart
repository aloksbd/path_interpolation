import 'dart:ui';

import 'package:shrig_test/geometry/path_generator.dart';

class CanvasPathGeometry {
  static Path computePath({
    required Offset reducedPoint,
    required List<Offset> pathPoints,
  }) {
    return PathGenerator.generateSmoothPath([reducedPoint, ...pathPoints]);
  }

  static Tangent? computeEndTangent(Path path) {
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return null;

    final metric = metrics.first;
    return metric.getTangentForOffset(metric.length);
  }

  static List<double> _fullCircleDistances({
    required Path path,
    required double circleRadius,
  }) {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    final diameter = circleRadius * 2;
    final distances = <double>[];

    double d = circleRadius;
    while (d <= length - circleRadius) {
      distances.add(d);
      d += diameter;
    }

    return distances;
  }

  static double _tailCircleDistance({
    required Path path,
    required double circleRadius,
  }) {
    final full = _fullCircleDistances(path: path, circleRadius: circleRadius);
    if (full.isEmpty) return circleRadius;
    return full.last + circleRadius * 2;
  }

  static List<Offset> computeFullCircleCenters({
    required Path path,
    required double circleRadius,
  }) {
    final metric = path.computeMetrics().first;
    return _fullCircleDistances(path: path, circleRadius: circleRadius).map((d) {
      final t = metric.getTangentForOffset(d)!;
      return t.position;
    }).toList();
  }

  static Offset computeTailCircleCenter({
    required Path path,
    required double circleRadius,
  }) {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    final end = metric.getTangentForOffset(length)!;
    final dir = end.vector / end.vector.distance;

    final overflow =
        _tailCircleDistance(path: path, circleRadius: circleRadius) - length;
    return end.position + dir * overflow;
  }

  static Path buildTailClip(Path path) {
    final tangent = computeEndTangent(path);
    if (tangent == null) return Path();

    final p = tangent.position;
    final dir = tangent.vector;

    final normal = Offset(-dir.dy, dir.dx);
    final far = 2000.0;

    final p1 = p + normal * far;
    final p2 = p - normal * far;

    final p3 = p2 - dir * far;
    final p4 = p1 - dir * far;

    return Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(p3.dx, p3.dy)
      ..lineTo(p4.dx, p4.dy)
      ..close();
  }
}

