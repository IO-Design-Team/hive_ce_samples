import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'hive/hive_registrar.g.dart';
import 'new_todo_dialog.dart';
import 'todo.dart';
import 'todo_list.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  final settings = await Hive.openBox<bool>('settings');
  final todos = await Hive.openBox<Todo>('todos');
  runApp(
    MaterialApp(
      theme: ThemeData(fontFamily: 'OpenSans'),
      home: TodoPage(settings, todos),
    ),
  );
}

class TodoPage extends StatelessWidget {
  const TodoPage(this.settings, this.todos, {super.key});

  final Box<bool> settings;
  final Box<Todo> todos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: StreamBuilder(
              stream: settings.watch(key: 'reversed'),
              builder: (context, _) {
                final reversed = settings.get('reversed') ?? true;
                return Column(
                  spacing: 12,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 20,
                      children: [
                        const Text(
                          'Hive To-Do',
                          style: TextStyle(fontSize: 40),
                        ),
                        IconButton(
                          icon: Icon(
                            reversed
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                          ),
                          tooltip: reversed
                              ? 'Show oldest first'
                              : 'Show newest first',
                          onPressed: () => settings.put('reversed', !reversed),
                        ),
                      ],
                    ),
                    const Text(
                      kIsWeb
                          ? 'Refresh this tab to test persistence.'
                          : 'Restart the app to test persistence.',
                    ),
                    Expanded(child: TodoList(todos, reversed: reversed)),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final name = await showDialog<String>(
            context: context,
            builder: (_) => const NewTodoDialog(),
          );
          if (name != null) {
            await todos.add(Todo(name: name, created: DateTime.now()));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
