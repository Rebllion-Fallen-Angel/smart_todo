import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_todo/pages/login.dart';
import 'package:firebase_todo/pages/mainpage.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // User logged in
        if (snapshot.hasData) {
          return const Mainpage();
        }

        // User NOT logged in
        return const LoginPage();
      },
    );
  }
}
