import 'package:flutter/material.dart';
import 'package:meals/core/colors_manager.dart';
import 'package:meals/core/style_manager.dart';
import 'package:meals/features/auth/signup/signup_screen.dart';
import 'package:meals/features/auth/widgets/custom_button.dart';
import 'package:meals/features/auth/widgets/custom_textfeild.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Text('login', style: StyleManager.blackHeaderText),
                SizedBox(height: 40),
                CustomTextfaield(
                  controller: emailController,
                  icon: Icon(Icons.email),
                  obscure: false,
                  label: 'email',
                  validate: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                CustomTextfaield(
                  obscure: true,
                  controller: passwordController,
                  icon: Icon(Icons.key),
                  label: 'passord',
                  validate: (value) {
                    if (value == null || value.isEmpty || value.length < 6) {
                      return "pasword is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 70),
                Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      'Create an account',
                      style: StyleManager.whiteHeaderText.copyWith(
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                CustomButton(onPressed: () {}, title: 'Login'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
