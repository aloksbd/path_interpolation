import 'dart:ui';

import 'package:shrig_test/geometry/path_generator.dart';

class CanvasPathGeometry {
  final List<Offset> pathPoints;
  final Offset reducedPoint;
  final double circleRadius;

  const CanvasPathGeometry({
    required this.pathPoints,
    required this.reducedPoint,
    required this.circleRadius,
  });

  Path get path {
    return PathGenerator.generateSmoothPath([reducedPoint, ...pathPoints]);
  }

  Tangent? get endTangent {
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return null;

    final metric = metrics.first;
    return metric.getTangentForOffset(metric.length);
  }

  double get pathLength {
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return 0;
    return metrics.first.length;
  }

  List<double> get circleDistances {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    final distances = <double>[];
    double d = circleRadius;

    while (d <= length) {
      distances.add(d);
      d += circleRadius * 2;
    }

    // tail center beyond path
    distances.add(d);
    return distances;
  }

  List<Offset> get circleCenters {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    final centers = <Offset>[];

    for (final d in circleDistances) {
      if (d <= length) {
        final t = metric.getTangentForOffset(d)!;
        centers.add(t.position);
      } else {
        final end = metric.getTangentForOffset(length)!;
        final overflow = d - length;
        centers.add(end.position + _normalized(end.vector) * overflow);
      }
    }

    return centers;
  }

  List<double> get fullCircleDistances {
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

  double get tailCircleDistance {
    final full = fullCircleDistances;
    if (full.isEmpty) return circleRadius;
    return full.last + circleRadius * 2;
  }

  List<Offset> get fullCircleCenters {
    final metric = path.computeMetrics().first;
    return fullCircleDistances.map((d) {
      final t = metric.getTangentForOffset(d)!;
      return t.position;
    }).toList();
  }

  Offset get tailCircleCenter {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    final end = metric.getTangentForOffset(length)!;
    final dir = end.vector / end.vector.distance;

    final overflow = tailCircleDistance - length;
    return end.position + dir * overflow;
  }

  List<Offset> get fullCircles {
    final metric = path.computeMetrics().first;
    final length = metric.length;

    return circleCenters.where((c) {
      final d = _distanceAlongPath(c);
      return d + circleRadius <= length;
    }).toList();
  }

  Path buildTailClip() {
    final tangent = endTangent!;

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

  double _distanceAlongPath(Offset point) {
    final metric = path.computeMetrics().first;

    for (double d = 0; d <= metric.length; d += 1) {
      final pos = metric.getTangentForOffset(d)!.position;
      if ((pos - point).distance < 1) return d;
    }

    return metric.length;
  }

  static Offset _normalized(Offset v) {
    final l = v.distance;
    return l == 0 ? v : v / l;
  }
}

