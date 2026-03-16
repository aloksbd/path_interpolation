enum LineType { bestFit, projection }

class LineModel {
  final double slope;
  final double intercept;
  final LineType type;

  LineModel({required this.slope, required this.intercept, required this.type});

  double y(double x) => slope * x + intercept;
}
