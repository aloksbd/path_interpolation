// import 'package:flutter/material.dart';

// import '../../viewmodel/canvas_view_model.dart';

// class DebugProjectionPainter {
//   static void draw(Canvas canvas, CanvasViewModel vm) {
//     final linePaint = Paint()
//       ..color = Colors.grey
//       ..strokeWidth = 1;

//     final projectionPaint = Paint()..color = Colors.purple;

//     final projections = vm.candidateProjections;

//     for (int i = 0; i < projections.length; i++) {
//       final candidate = vm.candidatePoints[i].position;
//       final projection = projections[i];

//       // draw perpendicular line
//       canvas.drawLine(candidate, projection, linePaint);

//       // draw projection point
//       canvas.drawCircle(projection, 6, projectionPaint);
//     }

//     // draw reduced point
//     final reduced = vm.reducedPoint;

//     canvas.drawCircle(reduced, 10, Paint()..color = Colors.blueAccent);
//   }
// }
