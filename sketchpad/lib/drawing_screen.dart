import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sketchpad/colored_path.dart';
import 'package:sketchpad/drawing_area.dart';
import 'package:sketchpad/path_painter.dart';

const colors = [
  Colors.black,
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.amber,
];

class DrawingScreen extends StatefulWidget {
  const new(this.paths, {super.key});

  final Box<ColoredPath> paths;

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  Color selectedColor = colors.first;

  @override
  Widget build(BuildContext context) {
    final paths = widget.paths;
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder(
          stream: paths.watch(),
          builder: (context, _) => Column(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    for (final path in paths.values)
                      CustomPaint(
                        painter: PathPainter(path.color, path.points),
                      ),
                    RepaintBoundary(
                      child: DrawingArea(
                        color: selectedColor,
                        onDraw: (points) =>
                            paths.add(ColoredPath(selectedColor, points)),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final color in colors)
                    GestureDetector(
                      onTap: () => setState(() => selectedColor = color),
                      child: CircleAvatar(
                        radius: selectedColor == color ? 24 : 16,
                        backgroundColor: color,
                      ),
                    ),
                  IconButton(
                    tooltip: 'Clear',
                    icon: const Icon(Icons.delete),
                    onPressed: paths.isEmpty ? null : paths.clear,
                  ),
                  IconButton(
                    tooltip: 'Undo',
                    icon: const Icon(Icons.undo),
                    onPressed: paths.isEmpty
                        ? null
                        : () => paths.deleteAt(paths.length - 1),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
