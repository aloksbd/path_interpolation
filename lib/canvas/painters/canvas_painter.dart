import 'package:flutter/material.dart';
import 'package:shrig_test/canvas/painters/circle_painter.dart';
import '../../geometry/end_clip_builder.dart';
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
    CirclePainter.drawCircleShiftedAlongPath(
      canvas,
      vm.path,
      vm.pathLength,
      12,
      vm.circleCenters.last,
    );
    CirclePainter.draw(canvas, vm.circleCenters, vm.path);
    // _drawCircles(canvas, size);
  }

  @override
  bool shouldRepaint(covariant CanvasPainter oldDelegate) => true;
}
