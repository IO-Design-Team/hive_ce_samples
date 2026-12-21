import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await Hive.initFlutter();
  final box = await Hive.openBox<int>('myBox');
  runApp(
    MaterialApp(
      theme: ThemeData(fontFamily: 'OpenSans'),
      home: CounterPage(box),
    ),
  );
}

class CounterPage extends StatelessWidget {
  const CounterPage(this.box, {super.key});

  final Box<int> box;

  int get count => box.get('counter') ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hive CE Counter')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            const Text(
              kIsWeb
                  ? 'Refresh this tab to test persistence.'
                  : 'Restart the app to test persistence.',
            ),
            StreamBuilder(
              stream: box.watch(key: 'counter'),
              builder: (context, _) => Text(
                '$count',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          FloatingActionButton(
            heroTag: 'decrement',
            onPressed: () => box.put('counter', count - 1),
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          FloatingActionButton(
            heroTag: 'increment',
            onPressed: () => box.put('counter', count + 1),
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
