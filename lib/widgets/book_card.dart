import 'package:liblend_mobile_application/models/book.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/book_cover.dart';
import 'package:material_ui/material_ui.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: BookCover(book: book)),
        SizedBox(height: 8),
        Text(
          book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        Text(
          book.author,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: AppColors.muted),
        ),
        SizedBox(height: 4),
        Text(
          book.status,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.teal,
          ),
        ),
      ],
    );
  }
}
