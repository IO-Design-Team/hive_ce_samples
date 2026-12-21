import 'package:material_ui/material_ui.dart';

Future<String?> showNewTodoDialog(BuildContext context) {
  var name = '';
  return showDialog<String>(
    context: context,
    builder: (context) {
      void submit() {
        if (name.isNotEmpty) Navigator.pop(context, name);
      }

      return AlertDialog(
        title: const Text('Create To-Do Entry'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter a task'),
          onChanged: (value) => name = value.trim(),
          onSubmitted: (_) => submit(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(onPressed: submit, child: const Text('Add')),
        ],
      );
    },
  );
}
