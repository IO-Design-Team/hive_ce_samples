import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'colored_path.dart';
import 'colored_path_adapter.dart';
import 'drawing_screen.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(ColoredPathAdapter());
  final paths = await Hive.openBox<ColoredPath>('sketch');
  runApp(
    MaterialApp(
      title: 'Hive CE Sketchpad',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'OpenSans'),
      home: DrawingScreen(paths),
    ),
  );
}
