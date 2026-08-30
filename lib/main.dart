import 'package:calorie_tracker/setup/setup_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'features/home/providers/home_provider.dart';

import 'package:calorie_tracker/setup/account_setup_screen.dart';

import 'features/home/screens/home_screen.dart';
import 'features/tracker/providers/tracker_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SetupProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => TrackerProvider()),
      ],
      child: const CalorieTrackerApp(),
    ),
  );
}

class CalorieTrackerApp extends StatelessWidget {
  const CalorieTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calorie Tracker',
      theme: AppTheme.lightTheme,
      home: const AccountSetupScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
