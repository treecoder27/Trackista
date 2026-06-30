import 'package:expense_tracker/view/login/sign_in_view.dart';
import 'package:flutter/material.dart';
import '../../common/color_extension.dart';
import '../../common_widget/primary_button.dart';
import '../../common_widget/round_textfield.dart';
import '../../common_widget/secondary_boutton.dart';
import '../main_tab/main_tab_view.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();

  @override
  void dispose() {
    txtEmail.dispose();
    txtPassword.dispose();
    super.dispose();
  }

  void createAccount() {
    final email = txtEmail.text.trim();
    final password = txtPassword.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email")),
      );
      return;
    }

    if (!email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid email")),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password must be at least 6 characters"),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainTabView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: TColor.gray,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Image.asset(
                "assets/img/app_logo.png",
                width: media.width * 0.45,
                fit: BoxFit.contain,
              ),

              const Spacer(),

              Text(
                "Create Account",
                style: TextStyle(
                  color: TColor.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Start tracking your expenses today",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: TColor.gray50,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),

              RoundTextField(
                title: "Email Address",
                controller: txtEmail,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 15),

              RoundTextField(
                title: "Password",
                controller: txtPassword,
                obscureText: true,
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Password must be at least 6 characters.",
                  style: TextStyle(
                    color: TColor.gray50,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              PrimaryButton(
                title: "Create Account",
                onPressed: createAccount,
              ),

              const Spacer(),

              Text(
                "Already have an account?",
                style: TextStyle(
                  color: TColor.white,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 20),

              SecondaryButton(
                title: "Sign In",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SignInView(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}