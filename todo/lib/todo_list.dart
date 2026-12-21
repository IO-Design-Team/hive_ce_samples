import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:todo/todo.dart';

class TodoList extends StatelessWidget {
  const new(this.todos, {required this.reversed, super.key});

  final Box<Todo> todos;
  final bool reversed;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: todos.watch(),
      builder: (context, _) {
        if (todos.isEmpty) {
          return const Center(child: Text('Nothing to do... Great!'));
        }
        return ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context, index) {
            final key = todos.keyAt(
              reversed ? todos.length - 1 - index : index,
            );
            final todo = todos.get(key);
            if (todo == null) return const SizedBox.shrink();
            return Card(
              child: ListTile(
                title: Text(
                  todo.name,
                  style: TextStyle(
                    decoration: todo.done ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  TimeOfDay.fromDateTime(todo.created.toLocal())
                      .format(context),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(todo.done ? Icons.clear : Icons.check),
                      onPressed: () => todos.put(key, todo.toggleDone()),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => todos.delete(key),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
