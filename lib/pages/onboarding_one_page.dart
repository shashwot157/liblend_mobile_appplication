import 'package:liblend_mobile_application/pages/onboarding_two_page.dart';
import 'package:liblend_mobile_application/widgets/onboarding_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingOnePage extends StatelessWidget {
  const OnboardingOnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      icon: Icons.search,
      title: "Find any book",
      description:
          "Search the catalogue and see if a book is on the shelf before you walk to the library.",
      buttonText: "Next",
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OnboardingTwoPage()),
        );
      },
    );
  }
}
