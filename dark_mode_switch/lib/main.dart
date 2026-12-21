import 'package:dark_mode_switch/hive/hive_registrar.g.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  final settings = await Hive.openBox<ThemeMode>('settings');

  runApp(
    StreamBuilder(
      stream: settings.watch(key: 'themeMode'),
      builder: (context, _) {
        final themeMode = settings.get('themeMode') ?? ThemeMode.light;
        return MaterialApp(
          darkTheme: ThemeData.dark(),
          themeMode: themeMode,
          home: Scaffold(
            body: Center(
              child: SwitchListTile(
                title: const Text('Dark mode'),
                value: themeMode == ThemeMode.dark,
                onChanged: (value) => settings.put(
                  'themeMode',
                  value ? ThemeMode.dark : ThemeMode.light,
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
