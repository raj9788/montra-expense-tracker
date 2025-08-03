import 'package:expense_tracker/core/res/media_res.dart';
import 'package:expense_tracker/features/auth/presentation/pages/sign_up.dart';
import 'package:expense_tracker/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:expense_tracker/features/onboarding/presentation/pages/onboarding_page_1.dart';
import 'package:expense_tracker/features/onboarding/presentation/pages/onboarding_page_2.dart';
import 'package:expense_tracker/features/onboarding/presentation/pages/onboarding_page_3.dart';
import 'package:expense_tracker/features/onboarding/presentation/pages/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://wlvqsosspaksxvmyuwis.supabase.co',
    anonKey:
        '<prefer publishable key instead of anon key for mobile and desktop apps>',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Montra',
      // home: OnboardingPage(
      //   title: 'Gain total control of your money',
      //   subtitle: 'Become your own money manager and make every cent count',
      //   imagePath: MediaRes.onboardingPage1Image,
      // ),
      home: SignUp(),
    );
  }
}
