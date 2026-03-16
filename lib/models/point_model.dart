import 'package:flutter/material.dart';

enum PointType { path, candidate, p2, reduced, projection }

class PointModel {
  Offset position;
  final PointType type;

  PointModel({required this.position, required this.type});
}
