import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sketchpad/colored_path.dart';
import 'package:sketchpad/drawing_screen.dart';
import 'package:sketchpad/hive/hive_registrar.g.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  final paths = await Hive.openBox<ColoredPath>('sketch');
  runApp(MaterialApp(home: DrawingScreen(paths)));
}
