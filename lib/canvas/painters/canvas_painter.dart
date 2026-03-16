import 'package:flutter/material.dart';
import '../../viewmodel/canvas_view_model.dart';
import 'line_painter.dart';
import 'path_painter.dart';
import 'points_painter.dart';

class CanvasPainter extends CustomPainter {
  final CanvasViewModel vm;

  CanvasPainter(this.vm);

  @override
  void paint(Canvas canvas, Size size) {
    if (!vm.isInitialized) return;

    LinePainter.draw(canvas, size, vm.lines);
    PathPainter.draw(canvas, vm.path);
    PointsPainter.draw(canvas, vm.points);
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) => true;
}
