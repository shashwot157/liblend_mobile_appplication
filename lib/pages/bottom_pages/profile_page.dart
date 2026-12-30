import 'package:liblend_mobile_application/pages/login_page.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/info_row.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text(
            "Profile",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 24),
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.darkGreen,
                child: Text(
                  "RH",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ram Hari",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "ramhari@gmail.com",
                      style: TextStyle(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Text(
            "Account",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          InfoRow(label: "Full name", value: "Ram Hari"),
          InfoRow(label: "Email", value: "ramhari@gmail.com"),
          InfoRow(label: "Phone", value: "+977 9842388464"),
          SizedBox(height: 16),
          Text(
            "Library activity",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          InfoRow(label: "Borrowed now", value: "1"),
          InfoRow(label: "Ready for pickup", value: "1"),
          InfoRow(label: "Waitlist", value: "1"),
          SizedBox(height: 16),
          Text(
            "Settings",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Due date reminder"),
            subtitle: Text("2 days before due date"),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text("Change password"),
            trailing: Icon(Icons.chevron_right),
          ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                  (route) => false,
                );
              },
              child: Text("Log out"),
            ),
          ),
        ],
      ),
    );
  }
}
