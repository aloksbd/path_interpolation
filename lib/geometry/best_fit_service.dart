import 'dart:ui';
import '../models/line_model.dart';

class BestFitService {
  static LineModel compute(List<Offset> pts) {
    final n = pts.length;
    if (n == 0) {
      return LineModel(slope: 0, intercept: 0, type: LineType.bestFit);
    }

    double sumX = 0;
    double sumY = 0;

    for (final p in pts) {
      sumX += p.dx;
      sumY += p.dy;
    }

    final meanX = sumX / n;
    final meanY = sumY / n;

    double numerator = 0;
    double denominator = 0;

    for (final p in pts) {
      numerator += (p.dx - meanX) * (p.dy - meanY);
      denominator += (p.dx - meanX) * (p.dx - meanX);
    }

    final slope = numerator / denominator;
    final intercept = meanY - slope * meanX;

    return LineModel(
      slope: slope,
      intercept: intercept,
      type: LineType.bestFit,
    );
  }
}
