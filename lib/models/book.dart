import 'package:material_ui/material_ui.dart';

class Book {
  const Book({
    required this.title,
    required this.author,
    required this.category,
    required this.status,
    required this.color,
  });

  final String title;
  final String author;
  final String category;
  final String status;
  final Color color;
}

const List<String> dummyCategories = [
  "Fiction",
  "Technology",
  "Finance",
  "History",
  "Self help",
];

const List<Book> dummyBooks = [
  Book(
    title: "Atomic Habits",
    author: "James Clear",
    category: "Self help",
    status: "Out of stock",
    color: Color(0xFFB7791F),
  ),
  Book(
    title: "Dune",
    author: "Frank Herbert",
    category: "Fiction",
    status: "1 available",
    color: Color(0xFF9C4A1A),
  ),
  Book(
    title: "Clean Code",
    author: "Robert C. Martin",
    category: "Technology",
    status: "Due 22 Oct",
    color: Color(0xFF1E3A5F),
  ),
  Book(
    title: "Deep Work",
    author: "Cal Newport",
    category: "Self help",
    status: "3 available",
    color: Color(0xFF6B4E16),
  ),
  Book(
    title: "The Psychology of Money",
    author: "Morgan Housel",
    category: "Finance",
    status: "2 available",
    color: Color(0xFF3E6B48),
  ),
  Book(
    title: "1984",
    author: "George Orwell",
    category: "Fiction",
    status: "Overdue",
    color: Color(0xFF8B1E1E),
  ),
];
