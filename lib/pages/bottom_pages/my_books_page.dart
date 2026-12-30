import 'package:liblend_mobile_application/models/my_book.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/book_tile.dart';
import 'package:material_ui/material_ui.dart';

class MyBooksPage extends StatefulWidget {
  const MyBooksPage({super.key});

  @override
  State<MyBooksPage> createState() => _MyBooksPageState();
}

class _MyBooksPageState extends State<MyBooksPage> {
  final List<String> sections = ["Ready for pickup", "Borrowed", "Waitlist"];
  bool showHistory = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text(
            "My books",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              ChoiceChip(
                label: Text("Current · ${dummyMyBooks.length}"),
                selected: !showHistory,
                showCheckmark: false,
                backgroundColor: AppColors.field,
                selectedColor: AppColors.darkGreen,
                side: BorderSide.none,
                labelStyle: TextStyle(
                  color: !showHistory ? Colors.white : AppColors.text,
                ),
                onSelected: (value) {
                  setState(() {
                    showHistory = false;
                  });
                },
              ),
              SizedBox(width: 8),
              ChoiceChip(
                label: Text("History · ${dummyHistory.length}"),
                selected: showHistory,
                showCheckmark: false,
                backgroundColor: AppColors.field,
                selectedColor: AppColors.darkGreen,
                side: BorderSide.none,
                labelStyle: TextStyle(
                  color: showHistory ? Colors.white : AppColors.text,
                ),
                onSelected: (value) {
                  setState(() {
                    showHistory = true;
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 24),
          if (!showHistory)
            for (final String section in sections) ...[
              Text(
                section,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              ...dummyMyBooks
                  .where((item) => item.section == section)
                  .map(
                    (item) => BookTile(
                      book: item.book,
                      detail: item.detail,
                      note: item.note,
                    ),
                  ),
              SizedBox(height: 12),
            ],
          if (showHistory)
            ...dummyHistory.map(
              (book) => BookTile(book: book, detail: "Returned"),
            ),
        ],
      ),
    );
  }
}
