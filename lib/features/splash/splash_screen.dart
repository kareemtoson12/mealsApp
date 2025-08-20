import 'package:flutter/material.dart';
import 'package:meals/core/colors_manager.dart';
import 'package:meals/core/style_manager.dart';
import 'package:meals/features/onboarding/on_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Center(child: SizedBox(child: Image.asset('assets/splash.png'))),
          SizedBox(height: 15),
          Text('Popular Recipes', style: StyleManager.blackHeaderText),
        ],
      ),
    );
  }
}
