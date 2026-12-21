import 'dart:ui';

class ColoredPath {
  ColoredPath(this.colorIndex, List<Offset> points)
    : points = List.unmodifiable(points);

  final int colorIndex;
  final List<Offset> points;
}
