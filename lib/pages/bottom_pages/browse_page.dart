import 'package:liblend_mobile_application/models/book.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/book_card.dart';
import 'package:material_ui/material_ui.dart';

class BrowsePage extends StatefulWidget {
  const BrowsePage({super.key});

  @override
  State<BrowsePage> createState() => _BrowsePageState();
}

class _BrowsePageState extends State<BrowsePage> {
  final List<String> categories = ["All", ...dummyCategories];
  String selectedCategory = "All";
  String query = "";

  @override
  Widget build(BuildContext context) {
    final List<Book> books = dummyBooks.where((book) {
      final bool matchesCategory =
          selectedCategory == "All" || book.category == selectedCategory;
      final bool matchesQuery =
          book.title.toLowerCase().contains(query.toLowerCase()) ||
          book.author.toLowerCase().contains(query.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Browse books",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 16),
            TextField(
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search books, authors...",
                hintStyle: TextStyle(color: AppColors.muted),
                prefixIcon: Icon(Icons.search, color: AppColors.muted),
                filled: true,
                fillColor: AppColors.field,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final String category = categories[index];
                  final bool selected = category == selectedCategory;
                  return Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      showCheckmark: false,
                      backgroundColor: AppColors.field,
                      selectedColor: AppColors.darkGreen,
                      side: BorderSide.none,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.text,
                      ),
                      onSelected: (value) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            Text(
              "${books.length} books",
              style: TextStyle(fontSize: 13, color: AppColors.muted),
            ),
            SizedBox(height: 12),
            Expanded(
              child: books.isEmpty
                  ? Center(child: Text("No books found"))
                  : GridView.builder(
                      itemCount: books.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.62,
                      ),
                      itemBuilder: (context, index) {
                        return BookCard(book: books[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
