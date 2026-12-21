import 'dart:ui';

class ColoredPath {
  ColoredPath(this.color, List<Offset> points)
    : points = List.unmodifiable(points);

  final Color color;
  final List<Offset> points;
}
