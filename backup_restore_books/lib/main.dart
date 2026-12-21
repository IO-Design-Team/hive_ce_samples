import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';

const List<String> books = [
  'Harry Potter',
  'To Kill a Mockingbird',
  'The Hunger Games',
  'The Giver',
  'Brave New World',
  'Unwind',
  'World War Z',
  'The Lord of the Rings',
  'The Hobbit',
  'Moby Dick',
  'War and Peace',
  'Crime and Punishment',
  'The Adventures of Huckleberry Finn',
  'Catch-22',
  'The Sound and the Fury',
  'The Grapes of Wrath',
  'Heart of Darkness',
];

Future<void> main() async {
  await Hive.initFlutter();
  final favorites = await Hive.openBox<String>('favorite_books');
  runApp(MaterialApp(home: FavoriteBooks(favorites)));
}

class FavoriteBooks extends StatelessWidget {
  const FavoriteBooks(this.favorites, {super.key});

  final Box<String> favorites;

  Future<void> backup() async {
    final data = favorites.toMap().map(
      (key, title) => MapEntry(key.toString(), title),
    );
    await FilePicker.saveFile(
      fileName: 'favorites.hivebackup',
      bytes: utf8.encode(jsonEncode(data)),
    );
  }

  Future<void> restore(BuildContext context) async {
    final file = await FilePicker.pickFile();
    if (file == null) return;

    final restored = <int, String>{};
    try {
      final data = jsonDecode(utf8.decode(await file.readAsBytes()));
      if (data is! Map<String, dynamic> || data.isEmpty) {
        throw const FormatException();
      }
      for (final entry in data.entries) {
        final index = int.parse(entry.key);
        if (index < 0 || index >= books.length || books[index] != entry.value) {
          throw const FormatException();
        }
        restored[index] = books[index];
      }
    } on FormatException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid favorites backup.')),
        );
      }
      return;
    }

    await favorites.putAll(restored);
    await favorites.deleteAll(
      favorites.keys.where((key) => !restored.containsKey(key)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Books'),
        actions: [
          StreamBuilder(
            stream: favorites.watch(),
            builder: (context, _) => IconButton(
              tooltip: 'Back up favorites',
              icon: const Icon(Icons.backup),
              onPressed: favorites.isEmpty ? null : backup,
            ),
          ),
          IconButton(
            tooltip: 'Restore favorites',
            icon: const Icon(Icons.restore),
            onPressed: () => restore(context),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: favorites.watch(),
        builder: (context, _) {
          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              final isFavorite = favorites.containsKey(index);
              return ListTile(
                title: Text(book),
                trailing: IconButton(
                  isSelected: isFavorite,
                  selectedIcon: const Icon(Icons.favorite, color: Colors.red),
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {
                    if (isFavorite) {
                      favorites.delete(index);
                    } else {
                      favorites.put(index, book);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
