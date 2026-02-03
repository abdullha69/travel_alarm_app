import 'package:flutter/material.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';

void main() {
  runApp(const TravelAlarmApp());
}

class TravelAlarmApp extends StatelessWidget {
  const TravelAlarmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}
