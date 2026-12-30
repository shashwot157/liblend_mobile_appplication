import 'package:liblend_mobile_application/models/book.dart';

class MyBook {
  const MyBook({
    required this.book,
    required this.section,
    required this.detail,
    required this.note,
  });

  final Book book;
  final String section;
  final String detail;
  final String note;
}

final List<MyBook> dummyMyBooks = [
  MyBook(
    book: dummyBooks[1],
    section: "Ready for pickup",
    detail: "Collect tomorrow · Library desk",
    note: "Ready for pickup",
  ),
  MyBook(
    book: dummyBooks[2],
    section: "Borrowed",
    detail: "Due 22 Oct · 2 days left",
    note: "Due soon",
  ),
  MyBook(
    book: dummyBooks[0],
    section: "Waitlist",
    detail: "You're #2 in line",
    note: "We'll notify you",
  ),
];

final List<Book> dummyHistory = [dummyBooks[3], dummyBooks[4]];
