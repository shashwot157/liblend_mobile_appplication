import 'package:liblend_mobile_application/pages/splash_page.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LibLend',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: SplashPage(),
    );
  }
}
