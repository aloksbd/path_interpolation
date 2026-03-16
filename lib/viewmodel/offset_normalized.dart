import 'dart:ui';

extension OffsetNormalize on Offset {
  Offset normalized() {
    final l = distance;
    return l == 0 ? this : this / l;
  }
}
