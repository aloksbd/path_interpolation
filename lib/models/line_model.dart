class LineModel {
  final double slope;
  final double intercept;

  LineModel({required this.slope, required this.intercept});

  double y(double x) => slope * x + intercept;
}
