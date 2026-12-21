import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await Hive.initFlutter();
  final settings = await Hive.openBox<bool>('settings');

  runApp(
    StreamBuilder(
      stream: settings.watch(key: 'darkMode'),
      builder: (context, _) {
        final darkMode = settings.get('darkMode') ?? false;
        return MaterialApp(
          darkTheme: ThemeData.dark(),
          themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
          home: Scaffold(
            body: Center(
              child: SwitchListTile(
                title: const Text('Dark mode'),
                value: darkMode,
                onChanged: (value) => settings.put('darkMode', value),
              ),
            ),
          ),
        );
      },
    ),
  );
}
