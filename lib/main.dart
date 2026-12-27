import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(seenOnboarding: await OnboardingScreen.seen()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.seenOnboarding});

  final bool seenOnboarding;

  static const Widget _login = Scaffold(body: Center(child: Text('Login')));

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Byte Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
      ),
      home: seenOnboarding ? _login : const OnboardingScreen(next: _login),
    );
  }
}
