import 'package:liblend_mobile_application/pages/onboarding_three_page.dart';
import 'package:liblend_mobile_application/widgets/onboarding_widget.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingTwoPage extends StatelessWidget {
  const OnboardingTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      icon: Icons.event_available,
      title: "Reserve for your day",
      description:
          "Pick the day you plan to visit and your copy is held until the end of that day.",
      buttonText: "Next",
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OnboardingThreePage()),
        );
      },
    );
  }
}
