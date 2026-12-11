import 'package:liblend_mobile_application/pages/onboarding_three_page.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingTwoPage extends StatelessWidget {
  const OnboardingTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_available, size: 100, color: Color(0xFF063830)),
            SizedBox(height: 8),
            Text(
              "Reserve for your day",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Pick the day you plan to visit and your copy is held until the end of that day.",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Color(0xFF063830),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OnboardingThreePage()),
                  );
                },
                child: Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}