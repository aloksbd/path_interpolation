import 'package:flutter/material.dart';
import 'package:shrig_test/models/drawable_line_model.dart';
import 'package:shrig_test/models/point_model.dart';

import 'helpers/canvas_geometry_view_model.dart';
import 'helpers/canvas_path_view_model.dart';
import 'helpers/points_view_model.dart';

class CanvasViewModel extends ChangeNotifier {
  static const double hitRadius = 30;
  final double circleRadius = 12;

  final PointsViewModel _pointsVm = PointsViewModel();

  List<PointModel> get points => [
    ..._pointsVm.candidatePoints,
    ..._pointsVm.pathPoints,
    ..._geometryVm.candidateProjections,
    _geometryVm.reducedPointModel,
  ];

  List<DrawableLineModel> get lines => _geometryVm.lines;

  Path get path => _pathVm.path;

  bool get isInitialized => _pointsVm.isInitialized;

  int? activeIndex;

  Size canvasSize = Size.zero;

  void setCanvasSize(Size size) {
    if (isInitialized) return;
    canvasSize = size;
    _pointsVm.initialize(size);
    notifyListeners();
  }

  void onPanStart(Offset position) {
    activeIndex = _pointsVm.hitTest(position, radius: hitRadius);
  }

  void onPanUpdate(Offset position) {
    if (activeIndex == null) return;

    final clamped = _clampToCanvas(position);

    _pointsVm.movePoint(activeIndex!, clamped);

    notifyListeners();
  }

  void onPanEnd() {
    activeIndex = null;
  }

  Offset _clampToCanvas(Offset pos) {
    final dx = pos.dx.clamp(0.0, canvasSize.width);
    final dy = pos.dy.clamp(0.0, canvasSize.height);

    return Offset(dx, dy);
  }

  CanvasGeometryViewModel get _geometryVm {
    return CanvasGeometryViewModel(pointsVm: _pointsVm, canvasSize: canvasSize);
  }

  CanvasPathViewModel get _pathVm {
    final pathOffsets = _pointsVm.pathPoints.map((p) => p.position).toList();
    return CanvasPathViewModel(
      pathPoints: pathOffsets,
      reducedPoint: _geometryVm.reducedPoint,
      circleRadius: circleRadius,
    );
  }

  List<Offset> get fullCircleCenters => _pathVm.fullCircleCenters;

  Offset get tailCircleCenter => _pathVm.tailCircleCenter;

  Path buildTailClip(Size size) => _pathVm.buildTailClip();
}
