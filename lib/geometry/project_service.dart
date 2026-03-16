import 'dart:ui';
import '../models/line_model.dart';
import '../models/point_model.dart';

class ProjectionService {
  static PointModel projectPoint(Offset point, LineModel line) {
    final m = line.slope;
    final b = line.intercept;

    // line equation: y = mx + b
    // convert to ax + by + c = 0

    final a = -m;
    final b2 = 1.0;
    final c = -b;

    final x0 = point.dx;
    final y0 = point.dy;

    final denom = a * a + b2 * b2;

    final x = (b2 * (b2 * x0 - a * y0) - a * c) / denom;

    final y = (a * (-b2 * x0 + a * y0) - b2 * c) / denom;

    return PointModel(position: Offset(x, y), type: PointType.projection);
  }
}
