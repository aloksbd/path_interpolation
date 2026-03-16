import 'dart:ui';

class ReductionService {
  static Offset selectFarthestProjection(List<Offset> projections, Offset p2) {
    projections.sort(
      (a, b) => (b - p2).distanceSquared.compareTo((a - p2).distanceSquared),
    );

    return projections.first;
  }
}
