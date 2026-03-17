import 'dart:ui';

import 'package:shrig_test/geometry/canvas_path_geometry.dart';

class CanvasPathViewModel {
  final List<Offset> pathPoints;
  final Offset reducedPoint;
  final double circleRadius;

  const CanvasPathViewModel({
    required this.pathPoints,
    required this.reducedPoint,
    required this.circleRadius,
  });

  Path get path => CanvasPathGeometry.computePath(
    reducedPoint: reducedPoint,
    pathPoints: pathPoints,
  );

  List<Offset> get fullCircleCenters =>
      CanvasPathGeometry.computeFullCircleCenters(
        path: path,
        circleRadius: circleRadius,
      );

  Offset get tailCircleCenter => CanvasPathGeometry.computeTailCircleCenter(
    path: path,
    circleRadius: circleRadius,
  );

  Path buildTailClip() => CanvasPathGeometry.buildTailClip(path);
}
