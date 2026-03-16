import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shrig_test/models/drawable_line_model.dart';
import 'package:shrig_test/models/point_model.dart';

import '../geometry/best_fit_service.dart';
import '../geometry/path_generator.dart';
import '../geometry/project_service.dart';
import '../geometry/reduction_service.dart';
import '../models/line_model.dart';
import 'points_creator.dart';

class CanvasViewModel extends ChangeNotifier {
  static const double hitRadius = 30;

  List<PointModel> _points = [];

  List<PointModel> get points => [
    ...candidatePoints,
    ...pathPoints,
    ..._candidateProjections,
    reducedPointModel,
  ];

  List<DrawableLineModel> get lines => [
    _drawableBestFitLine(canvasSize),
    ..._projectionLines,
  ];

  Path get path {
    final pathOffsets = pathPoints.map((p) => p.position).toList();
    return PathGenerator.generateSmoothPath([_reducedPoint, ...pathOffsets]);
  }

  bool get isInitialized => _points.isNotEmpty;

  List<PointModel> get candidatePoints => _points
      .where((p) => p.type == PointType.candidate || p.type == PointType.p2)
      .toList();

  List<PointModel> get pathPoints =>
      _points.where((p) => p.type == PointType.path).toList();

  PointModel get reducedPointModel {
    return PointModel(position: _reducedPoint, type: PointType.reduced);
  }

  PointModel get p2 => _points.firstWhere((p) => p.type == PointType.p2);

  int? activeIndex;

  Size canvasSize = Size.zero;

  void setCanvasSize(Size size) {
    if (isInitialized) return;
    canvasSize = size;
    _points = PointCreator.createTestPoints(size);
    notifyListeners();
  }

  int? _hitTest(Offset pos) {
    for (int i = 0; i < _points.length; i++) {
      final p = _points[i];

      if ((p.position - pos).distance < hitRadius) {
        return i;
      }
    }
    return null;
  }

  void onPanStart(Offset position) {
    activeIndex = _hitTest(position);
  }

  void onPanUpdate(Offset position) {
    if (activeIndex == null) return;

    final clamped = _clampToCanvas(position);

    points[activeIndex!].position = clamped;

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

  LineModel get _bestFitLine {
    final candidates = candidatePoints.map((p) => p.position).toList();

    return BestFitService.compute(candidates);
  }

  List<DrawableLineModel> get _projectionLines {
    final projections = _candidateProjections;

    final lines = <DrawableLineModel>[];

    for (int i = 0; i < candidatePoints.length; i++) {
      lines.add(
        DrawableLineModel(
          start: candidatePoints[i].position,
          end: projections[i].position,
          type: LineType.projection,
        ),
      );
    }

    return lines;
  }

  DrawableLineModel _drawableBestFitLine(Size size) {
    final line = _bestFitLine;

    final x1 = 0.0;
    final y1 = line.y(x1);

    final x2 = size.width;
    final y2 = line.y(x2);

    return DrawableLineModel(
      start: Offset(x1, y1),
      end: Offset(x2, y2),
      type: LineType.bestFit,
    );
  }

  List<PointModel> get _candidateProjections {
    return candidatePoints
        .map((p) => ProjectionService.projectPoint(p.position, _bestFitLine))
        .toList();
  }

  Offset get _reducedPoint {
    final projections = _candidateProjections.map((p) => p.position).toList();

    return ReductionService.selectFarthestProjection(projections, p2.position);
  }

  List<Offset> get circleCenters {
    const double circleRadius = 12;

    final metrics = path.computeMetrics().toList();

    if (metrics.isEmpty) return [];

    final metric = metrics.first; // single path
    final totalLength = metric.length;

    final centers = <Offset>[];

    double distance = circleRadius; // first center offset from start

    while (distance < totalLength) {
      final tangent = metric.getTangentForOffset(distance);
      if (tangent != null) {
        centers.add(tangent.position);
      }
      distance += circleRadius * 2; // move to next center
    }

    return centers;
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
}
