import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/app_state.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/setup_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const SerenityApp(),
    ),
  );
}

class SerenityApp extends StatelessWidget {
  const SerenityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return MaterialApp(
          title: 'Serenity Steps',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: appState.isDarkMode ? Brightness.dark : Brightness.light,
            primarySwatch: Colors.teal,
            fontFamily: 'Roboto',
          ),
          home: const WelcomeScreen(),
          routes: {
            '/login': (context) => const LoginScreen(),
            '/signup': (context) => const SignupScreen(),
            // Modified setup route to handle the case when no email is provided
            '/setup': (context) {
              // Get the email from route arguments if available
              final email = ModalRoute.of(context)?.settings.arguments as String?;
              return SetupScreen(userEmail: email ?? 'user@example.com');
            },
            '/home': (context) => const HomeScreen(),
          },
          // [Optional future] localization logic will go here
        );
      },
    );
  }
}