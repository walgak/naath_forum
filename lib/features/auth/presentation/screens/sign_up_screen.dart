// lib/features/auth/presentation/screens/sign_up_screen.dart

import 'package:flutter/material.dart';
import '../../../home/presentation/screens/topic_feed_screen.dart'; // To navigate to

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Clean, minimal App Bar
      appBar: AppBar(
        title: const Text('Join Naath Forum'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Large, clear header text
            const Text(
              'Create Your Community Member Account',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            // Standard Input Fields
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 30),

            // Primary Action Button (Solid, recognizable)
            ElevatedButton(
              onPressed: () {
                // MOCK ACTION: Navigate to the main feed after 'sign up'
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => const TopicFeedScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Sign Up',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                // Navigate to Sign-In screen (Future step)
              },
              child: const Text('Already have an account? Sign In'),
            )
          ],
        ),
      ),
    );
  }
}