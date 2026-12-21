import 'dart:ui';

import 'package:flutter/foundation.dart';

@immutable
class ColoredPath {
  new(this.color, List<Offset> points) : points = List.unmodifiable(points);

  final Color color;
  final List<Offset> points;
}
