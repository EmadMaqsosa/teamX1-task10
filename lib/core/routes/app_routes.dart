import 'package:flutter/material.dart';
import 'package:task10/features/auth/presentation/login_screen_mobile.dart';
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