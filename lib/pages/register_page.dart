import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:flutter_chat_app/services/auth/auth_service.dart';
import 'package:flutter_chat_app/components/my_button.dart';
import 'package:flutter_chat_app/components/my_dialog.dart';
import 'package:flutter_chat_app/components/my_textfield.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController =
      TextEditingController();
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  Future<void> register(BuildContext context) async {
    final authService = AuthService();

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmpasswordController.text;
    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      await MyDialog.show(context, "Please fill in all fields.");
      return;
    }

    if (password != confirmPassword) {
      await MyDialog.show(context, "Passwords don't match!");
      return;
    }

    try {
      await authService.signUpwithEmailAndPassword(email, password);
    } catch (e) {
      if (!context.mounted) return;

      await MyDialog.show(
        context,
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.messageSquare,
            size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 50),
          Text(
            "Let's create an account for you",
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 25),
          MyTextfield(controller: _emailController, hintText: "Email"),
          SizedBox(height: 10),
          MyTextfield(
            controller: _passwordController,
            hintText: "Password",
            obscureText: true,
          ),
          const SizedBox(height: 10),
          MyTextfield(
            controller: _confirmpasswordController,
            hintText: "Confirm password",
            obscureText: true,
          ),
          const SizedBox(height: 25),

          MyButton(text: "Register", onTap: () => register(context)),
          const SizedBox(height: 25),
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text(
                  "Login now",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
