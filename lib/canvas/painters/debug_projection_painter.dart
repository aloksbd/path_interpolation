// import 'package:flutter/material.dart';
// import '../../viewmodel/canvas_view_model.dart';

// class DebugProjectionPainter {
//   static void draw(Canvas canvas, CanvasViewModel vm) {
//     final line = vm.bestFitLine;

//     // --- Draw best-fit line dashed ---
//     final linePaint = Paint()
//       ..color = Colors.grey
//       ..strokeWidth = 2;

//     final start = Offset(0, line.y(0));
//     final end = Offset(vm.canvasSize.width, line.y(vm.canvasSize.width));

//     drawDashedLine(canvas, start, end, linePaint);

//     // --- Draw perpendicular lines + projection points ---
//     final projections = vm.candidateProjections;

//     for (int i = 0; i < projections.length; i++) {
//       final candidate = vm.candidatePoints[i].position;
//       final projection = projections[i];

//       // perpendicular line
//       canvas.drawLine(
//         candidate,
//         projection,
//         Paint()
//           ..color = Colors.grey.withOpacity(0.5)
//           ..strokeWidth = 1,
//       );

//       // projection point
//       canvas.drawCircle(projection, 6, Paint()..color = Colors.purple);

//       // optional label
//       _drawText(canvas, 'C${i + 1}', candidate);
//     }

//     // --- Draw P2 ---
//     canvas.drawCircle(vm.p2.position, 12, Paint()..color = Colors.green);
//     _drawText(canvas, 'P2', vm.p2.position);

//     // --- Draw reduced point ---
//     final reduced = vm.reducedPoint;
//     canvas.drawCircle(reduced, 10, Paint()..color = Colors.blueAccent);
//     _drawText(canvas, 'Reduced', reduced);
//   }

//   static void _drawText(Canvas canvas, String text, Offset position) {
//     final textPainter = TextPainter(
//       text: TextSpan(
//         text: text,
//         style: const TextStyle(
//           color: Colors.black,
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       textDirection: TextDirection.ltr,
//     );
//     textPainter.layout();
//     final offset = position + const Offset(10, -10);
//     textPainter.paint(canvas, offset);
//   }
// }
