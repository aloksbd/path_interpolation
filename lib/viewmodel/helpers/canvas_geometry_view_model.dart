import 'dart:ui';

import 'package:shrig_test/geometry/best_fit_service.dart';
import 'package:shrig_test/geometry/project_service.dart';
import 'package:shrig_test/geometry/reduction_service.dart';
import 'package:shrig_test/models/drawable_line_model.dart';
import 'package:shrig_test/models/point_model.dart';

import '../../models/line_model.dart';
import 'points_view_model.dart';

class CanvasGeometryViewModel {
  final PointsViewModel pointsVm;
  final Size canvasSize;

  const CanvasGeometryViewModel({
    required this.pointsVm,
    required this.canvasSize,
  });

  LineModel get bestFitLine {
    final candidates = pointsVm.candidatePoints.map((p) => p.position).toList();
    return BestFitService.compute(candidates);
  }

  DrawableLineModel drawableBestFitLine() {
    final line = bestFitLine;

    final x1 = 0.0;
    final y1 = line.y(x1);

    final x2 = canvasSize.width;
    final y2 = line.y(x2);

    return DrawableLineModel(
      start: Offset(x1, y1),
      end: Offset(x2, y2),
      type: LineType.bestFit,
    );
  }

  List<PointModel> get candidateProjections {
    return pointsVm.candidatePoints
        .map((p) => ProjectionService.projectPoint(p.position, bestFitLine))
        .toList();
  }

  Offset get reducedPoint {
    final projections = candidateProjections.map((p) => p.position).toList();
    return ReductionService.selectFarthestProjection(
      projections,
      pointsVm.p2.position,
    );
  }

  PointModel get reducedPointModel {
    return PointModel(position: reducedPoint, type: PointType.reduced);
  }

  List<DrawableLineModel> get projectionLines {
    final projections = candidateProjections;
    final candidates = pointsVm.candidatePoints;

    return List.generate(candidates.length, (i) {
      return DrawableLineModel(
        start: candidates[i].position,
        end: projections[i].position,
        type: LineType.projection,
      );
    });
  }

  List<DrawableLineModel> get lines => [
    drawableBestFitLine(),
    ...projectionLines,
  ];
}

