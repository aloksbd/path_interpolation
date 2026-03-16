import 'package:flutter/material.dart';
import '../models/point_model.dart';

class PointCreator {
  static List<PointModel> createTestPoints(Size size) {
    final w = size.width;
    final h = size.height;

    return [
      /// candidate points (left side)
      PointModel(position: Offset(w * 0.1, h * 0.3), type: PointType.candidate),
      PointModel(position: Offset(w * 0.15, h * 0.45), type: PointType.p2),
      PointModel(position: Offset(w * 0.1, h * 0.6), type: PointType.candidate),

      /// path points (right side)
      PointModel(position: Offset(w * 0.45, h * 0.3), type: PointType.path),
      PointModel(position: Offset(w * 0.65, h * 0.4), type: PointType.path),
      PointModel(position: Offset(w * 0.6, h * 0.7), type: PointType.path),
      PointModel(position: Offset(w * 0.8, h * 0.55), type: PointType.path),
    ];
  }
}
