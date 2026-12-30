import 'package:liblend_mobile_application/pages/dashboard_page.dart';
import 'package:liblend_mobile_application/pages/login_page.dart';
import 'package:liblend_mobile_application/theme/theme_data.dart';
import 'package:liblend_mobile_application/widgets/app_text_field.dart';
import 'package:liblend_mobile_application/widgets/auth_header.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final _gap = SizedBox(height: 16);

  final _globalKey = GlobalKey<FormState>();

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Full name cannot be empty";
    }
    if (!RegExp(r'^[A-Za-z ]+$').hasMatch(value.trim())) {
      return "Enter a valid name";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email cannot be empty";
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone cannot be empty";
    }
    if (!RegExp(r'^\+?[0-9]{10,13}$').hasMatch(value.replaceAll(" ", ""))) {
      return "Enter a valid phone number";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password cannot be empty";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  String? validateConfirm(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm password cannot be empty";
    }
    if (value != passwordController.text) {
      return "Passwords do not match";
    }
    return null;
  }

  void signup() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DashboardPage()),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthHeader(),
            Form(
              key: _globalKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Create your account",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 24),
                    AppTextField(
                      label: "Full name",
                      controller: nameController,
                      validator: validateName,
                    ),
                    _gap,
                    AppTextField(
                      label: "Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: validateEmail,
                    ),
                    _gap,
                    AppTextField(
                      label: "Phone",
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      validator: validatePhone,
                    ),
                    _gap,
                    AppTextField(
                      label: "Password",
                      controller: passwordController,
                      hintText: "Enter your password",
                      isPassword: true,
                      validator: validatePassword,
                    ),
                    _gap,
                    AppTextField(
                      label: "Confirm password",
                      controller: confirmController,
                      hintText: "Confirm your password",
                      isPassword: true,
                      validator: validateConfirm,
                    ),
                    SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: signup,
                        child: Text("Sign up"),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already a member?"),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Log in",
                            style: TextStyle(
                              color: AppColors.darkGreen,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
