import 'dart:ui';

enum LineType { bestFit, projection }

class DrawableLineModel {
  final Offset start;
  final Offset end;
  final LineType type;

  DrawableLineModel({
    required this.start,
    required this.end,
    required this.type,
  });
}
