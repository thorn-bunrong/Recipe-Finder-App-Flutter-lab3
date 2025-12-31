import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder/ui/onboarding.dart';
import 'package:recipe_finder/ui/home.dart';
import 'package:recipe_finder/ui/detail.dart';
import 'package:recipe_finder/ui/main_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Finder',
      theme: ThemeData(
        useMaterial3: true, // Material 3
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black87,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
          titleMedium: TextStyle(fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      routes: {
        '/': (_) => const OnboardingScreen(),
        '/main': (_) => const MainScreen(),
        '/home': (_) => const HomeScreen(),
        '/detail': (_) => const MealDetailScreen(),
      },
    );
  }
}
