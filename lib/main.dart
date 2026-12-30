import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task10/core/routes/app_routes.dart';
import 'package:task10/core/services/shared_preferences_service.dart';
<<<<<<< HEAD
=======
import 'package:task10/features/cart/presentation/cart_screen.dart';
import 'package:task10/features/favorites/presentation/favorites_screen.dart';
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
import 'package:task10/features/onboarding/presentation/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await SharedPreferencesService.init();
  final bool seenOnboarding = await OnboardingScreen.seen();

  runApp(MyApp(seenOnboarding: seenOnboarding));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.seenOnboarding});

  final bool seenOnboarding;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Byte Boutique',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(useMaterial3: true),
          scrollBehavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
            },
          ),
          initialRoute: seenOnboarding ? "signIn" : "/",
          routes: routes,
<<<<<<< HEAD
=======
         // home: MyCartScreen(),
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
        );
      },
    );
  }
}