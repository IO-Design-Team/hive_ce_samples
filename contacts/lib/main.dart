import 'package:contacts_hive/add_contact.dart';
import 'package:contacts_hive/contact.dart';
import 'package:contacts_hive/hive/hive_registrar.g.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  final contacts = await Hive.openBox<Contact>('contacts');
  runApp(MaterialApp(home: ContactsPage(contacts)));
}

class ContactsPage extends StatelessWidget {
  const new(this.contacts, {super.key});

  final Box<Contact> contacts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: StreamBuilder(
        stream: contacts.watch(),
        builder: (context, _) {
          if (contacts.isEmpty) {
            return const Center(child: Text('No contacts'));
          }
          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final key = contacts.keyAt(index);
              final contact = contacts.get(key);
              if (contact == null) return const SizedBox.shrink();
              return ListTile(
                title: Text(contact.name),
                subtitle: Text('${contact.phoneNumber}\nAge: ${contact.age}'),
                trailing: Text(contact.relationship.label),
                onLongPress: () async {
                  final delete = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Delete ${contact.name}?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                  if (delete == true) await contacts.delete(key);
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final contact = await Navigator.push<Contact>(
            context,
            MaterialPageRoute(builder: (_) => const AddContact()),
          );
          if (contact != null) await contacts.add(contact);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
