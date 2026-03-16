import 'dart:ui';

import 'package:shrig_test/models/point_model.dart';

import '../points_creator.dart';

class PointsViewModel {
  List<PointModel> _points = [];

  bool get isInitialized => _points.isNotEmpty;

  List<PointModel> get rawPoints => _points;

  List<PointModel> get candidatePoints => _points
      .where((p) => p.type == PointType.candidate || p.type == PointType.p2)
      .toList();

  List<PointModel> get pathPoints =>
      _points.where((p) => p.type == PointType.path).toList();

  PointModel get p2 => _points.firstWhere((p) => p.type == PointType.p2);

  void initialize(Size canvasSize) {
    if (isInitialized) return;
    _points = PointCreator.createTestPoints(canvasSize);
  }

  int? hitTest(Offset position, {required double radius}) {
    for (int i = 0; i < _points.length; i++) {
      if ((_points[i].position - position).distance < radius) {
        return i;
      }
    }
    return null;
  }

  void movePoint(int index, Offset position) {
    _points[index].position = position;
  }
}
