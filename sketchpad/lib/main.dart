import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'colored_path.dart';
import 'drawing_screen.dart';
import 'hive/hive_registrar.g.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  final paths = await Hive.openBox<ColoredPath>('sketch');
  runApp(MaterialApp(home: DrawingScreen(paths)));
}
