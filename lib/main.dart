import 'package:flutter/material.dart';
import 'features/auth/presentation/screens/sign_up_screen.dart'; // Import the screen we'll create

void main() {
  runApp(const NaathForumApp());
}

class NaathForumApp extends StatelessWidget {
  const NaathForumApp({super.key});

  @override
  Widget build(BuildContext context) {
    // We'll use a clean Material theme that aligns with HIG's principles:
    // Large titles, ample whitespace, and focused color palette.
    return MaterialApp(
      title: 'Naath Forum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Primary color for a trustworthy, official feel
        primarySwatch: Colors.blue,
        // Using a bright white background
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0, // Flat design is modern and clean
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 22, // Large title for emphasis
            fontWeight: FontWeight.bold,
          ),
        ),
        // Global text theme for a clear, readable font
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'SF Pro Display', // Hypothetically using a clean font
        ),
        useMaterial3: true,
      ),
      // Start with the Sign-Up screen for our initial flow
      home: const SignUpScreen(),
      // Eventually, we'll use a `routes.dart` file here.
    );
  }
}