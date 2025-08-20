import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meals/features/auth/cubit/auth_logic.dart';

import 'package:meals/features/auth/signup/signup_screen.dart';
import 'package:meals/core/db/firebase_fun.dart';
import 'package:meals/features/splash/splash_screen.dart';
import 'package:meals/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // User? user = FirebaseAuth.instance.currentUser;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(FirebaseFunctions())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
        //    isLoggedIn ? HomeScreen() : SignupScreen(),
      ),
    );
  }
}
