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

  CanvasPathGeometry get _geometry => CanvasPathGeometry(
    pathPoints: pathPoints,
    reducedPoint: reducedPoint,
    circleRadius: circleRadius,
  );

  Path get path => _geometry.path;

  Tangent? get endTangent => _geometry.endTangent;

  double get pathLength => _geometry.pathLength;

  List<double> get circleDistances => _geometry.circleDistances;

  List<Offset> get circleCenters => _geometry.circleCenters;

  List<double> get fullCircleDistances => _geometry.fullCircleDistances;

  double get tailCircleDistance => _geometry.tailCircleDistance;

  List<Offset> get fullCircleCenters => _geometry.fullCircleCenters;

  Offset get tailCircleCenter => _geometry.tailCircleCenter;

  List<Offset> get fullCircles => _geometry.fullCircles;

  Path buildTailClip() => _geometry.buildTailClip();
}

