import 'package:material_ui/material_ui.dart';

class NewTodoDialog extends StatefulWidget {
  const NewTodoDialog({super.key});

  @override
  State<NewTodoDialog> createState() => _NewTodoDialogState();
}

class _NewTodoDialogState extends State<NewTodoDialog> {
  String name = '';

  void submit() {
    if (name.isNotEmpty) Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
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
  }
}
