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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Books')),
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
