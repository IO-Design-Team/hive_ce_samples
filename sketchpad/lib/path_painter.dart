import 'dart:ui';

import 'package:flutter/rendering.dart';

class PathPainter extends CustomPainter {
  PathPainter(this.color, this.points);

  final Color color;
  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3;
    canvas.drawPoints(PointMode.polygon, points, paint);
  }

  @override
  bool shouldRepaint(PathPainter oldDelegate) => true;
}
