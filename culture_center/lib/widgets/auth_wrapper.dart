import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import '../screens/login_screen.dart'; // ← создадим позже
import '../screens/home_screen.dart'; // ← создадим позже

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        print('AuthWrapper → connectionState: ${snapshot.connectionState}');
        print(
          'AuthWrapper → hasData: ${snapshot.hasData}, data: ${snapshot.data?.uid}',
        );

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData && snapshot.data != null) {
          print('AuthWrapper → показываем HomeScreen');
          return const HomeScreen();
        }

        print('AuthWrapper → показываем LoginScreen');
        return const LoginScreen();
      },
    );
  }
}
