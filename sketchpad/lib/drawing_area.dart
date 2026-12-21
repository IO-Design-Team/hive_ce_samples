import 'package:flutter/widgets.dart';
import 'package:sketchpad/path_painter.dart';

class DrawingArea extends StatefulWidget {
  const new({required this.color, required this.onDraw, super.key});

  final Color color;
  final ValueChanged<List<Offset>> onDraw;

  @override
  State<DrawingArea> createState() => _DrawingAreaState();
}

class _DrawingAreaState extends State<DrawingArea> {
  final points = <Offset>[];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) =>
          setState(() => points.add(details.localPosition)),
      onPanUpdate: (details) =>
          setState(() => points.add(details.localPosition)),
      onPanEnd: (_) {
        widget.onDraw(points);
        setState(points.clear);
      },
      onPanCancel: () => setState(points.clear),
      child: CustomPaint(painter: PathPainter(widget.color, points)),
    );
  }
}
