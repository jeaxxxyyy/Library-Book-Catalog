import 'package:flutter/material.dart';

void main() {
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japays Library App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const BookListScreen(),
    );
  }
}

class BookListScreen extends StatelessWidget {
  const BookListScreen({super.key});

  // Sample data //
  final List<Map<String, String>> books = const [
    {'title': 'Encantadia', 'author': 'Aj Josol'},
    {'title': 'Alice in WonderLand', 'author': 'Eya Balansag'},
    {'title': 'Dora', 'author': 'Nicole Ragas'},
    {'title': 'Harry Potter', 'author': 'Jon Lubiano'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Japay Library Books'),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];

          return ListTile(
            leading: const Icon(Icons.book, color: Colors.pink),
            title: Text(book['title'] ?? ''),
            subtitle: Text(book['author'] ?? ''),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Now reading ${book['title']} by ${book['author']}.',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Read'),
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'You opened ${book['title']} by ${book['author']}.',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          );
        },
      ),
    );
  }
}