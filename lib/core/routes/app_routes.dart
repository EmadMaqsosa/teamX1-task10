import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:task10/features/auth/presentation/login_screen.dart';
=======
import 'package:task10/features/auth/presentation/login_screen_mobile.dart';
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
import 'package:task10/features/auth/presentation/register_screen.dart';
import 'package:task10/features/home/presentation/home_screen.dart';
import 'package:task10/features/onboarding/presentation/onboarding_screen.dart';

Map<String, WidgetBuilder> routes = {
  "/": (context) => OnboardingScreen(
        next: const LoginScreen(),
      ),
  "signIn": (context) => const LoginScreen(),
  "signUp": (context) => RegisterScreen(),
  "home" : (context) => HomeScreen()
};