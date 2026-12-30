import 'package:liblend_mobile_application/models/book.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/book_card.dart';
import 'package:liblend_mobile_application/widgets/notice_tile.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "LIBLEND / STUDENT",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Hi Ram,",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                backgroundColor: AppColors.field,
                child: Icon(
                  Icons.notifications_none,
                  color: AppColors.darkGreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          NoticeTile(
            icon: Icons.schedule,
            title: "Clean Code is due in 2 days",
            subtitle: "Return by 22 Oct to avoid late fees.",
          ),
          NoticeTile(
            icon: Icons.menu_book_outlined,
            title: "Dune is ready for pickup",
            subtitle: "Collect it tomorrow at the library desk.",
          ),
          SizedBox(height: 12),
          Text(
            "Explore by category",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: dummyCategories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Chip(
                    label: Text(dummyCategories[index]),
                    backgroundColor: AppColors.field,
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Your next chapter",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: dummyBooks.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: SizedBox(
                    width: 140,
                    child: BookCard(book: dummyBooks[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
