import 'package:flutter/material.dart';
import 'package:meals/core/colors_manager.dart';
import 'package:meals/core/style_manager.dart';
import 'package:meals/features/auth/login/login_screen.dart';
import 'package:meals/features/home/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Image.asset('assets/on1.png')),
            SizedBox(height: 90),
            Text(
              'Help your path to health goals with happiness',
              textAlign: TextAlign.center,
              style: StyleManager.whiteHeaderText,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(350, 50),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: Text('Login', style: TextStyle(fontSize: 15)),
            ),
          ],
        ),
      ),
    );
  }
}
