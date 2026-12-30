import 'package:liblend_mobile_application/pages/login_page.dart';
import 'package:liblend_mobile_application/widgets/onboarding_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingThreePage extends StatelessWidget {
  const OnboardingThreePage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      icon: Icons.notifications,
      title: "Never miss a due date",
      description:
          "Get a reminder two days before a book is due and keep every loan in one place.",
      buttonText: "Get started",
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      },
    );
  }
}
