import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'colored_path.dart';
import 'drawing_area.dart';
import 'path_painter.dart';

const colors = [
  Colors.black,
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.amber,
];

class DrawingScreen extends StatefulWidget {
  const DrawingScreen(this.paths, {super.key});

  final Box<ColoredPath> paths;

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  int selectedColorIndex = 0;

  @override
  Widget build(BuildContext context) {
    final paths = widget.paths;
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder(
          stream: paths.watch(),
          builder: (context, _) {
            return Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      for (final path in paths.values)
                        CustomPaint(
                          painter: PathPainter(
                            colors[path.colorIndex],
                            path.points,
                          ),
                        ),
                      RepaintBoundary(
                        child: DrawingArea(
                          color: colors[selectedColorIndex],
                          onDraw: (points) => paths.add(
                            ColoredPath(selectedColorIndex, points),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (var i = 0; i < colors.length; i++)
                      GestureDetector(
                        onTap: () => setState(() => selectedColorIndex = i),
                        child: CircleAvatar(
                          radius: selectedColorIndex == i ? 24 : 16,
                          backgroundColor: colors[i],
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
            );
          },
        ),
      ),
    );
  }
}
