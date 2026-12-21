import 'package:material_ui/material_ui.dart';

import 'contact.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key});

  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  final formKey = GlobalKey<FormState>();
  late String name;
  late int age;
  late String phoneNumber;
  Relationship relationship = Relationship.friend;

  void submit() {
    final form = formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    Navigator.pop(
      context,
      Contact(
        name: name,
        age: age,
        relationship: relationship,
        phoneNumber: phoneNumber,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add contact')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (value) =>
                  value!.trim().isEmpty ? 'Enter a name' : null,
              onSaved: (value) => name = value!.trim(),
            ),
            TextFormField(
              keyboardType: TextInputType.number,
              maxLength: 3,
              decoration: const InputDecoration(labelText: 'Age'),
              validator: (value) =>
                  (int.tryParse(value!) ?? -1) < 0 ? 'Enter a valid age' : null,
              onSaved: (value) => age = int.parse(value!),
            ),
            TextFormField(
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone'),
              validator: (value) =>
                  value!.trim().isEmpty ? 'Enter a phone number' : null,
              onSaved: (value) => phoneNumber = value!.trim(),
            ),
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: 'Relationship'),
              initialValue: relationship,
              items: [
                for (final value in Relationship.values)
                  DropdownMenuItem(value: value, child: Text(value.label)),
              ],
              onChanged: (value) => relationship = value!,
            ),
            FilledButton(onPressed: submit, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
