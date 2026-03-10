import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:socmed/firebase_options.dart';
import 'package:socmed/login/login.dart';
import 'package:socmed/screen/home_screen.dart';

// --- UNIQUE COLORS ---
const Color primaryColor = Colors.black; // Black primary
const Color accentColor = Color(0xFFFF6B6B); // Coral orange

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'INSTAVIBE',

      // --- LIGHT THEME ---
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blueGrey)
            .copyWith(secondary: accentColor, primary: primaryColor),
scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Roboto',
appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 1,
          titleTextStyle: TextStyle(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white54,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
        ),
      ),

      // --- DARK THEME ---
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSwatch(
            brightness: Brightness.dark, primarySwatch: Colors.blueGrey)
            .copyWith(secondary: accentColor, primary: primaryColor),
        scaffoldBackgroundColor: const Color(0xFF1B2631),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2C3E50),
          foregroundColor: Colors.white,
          elevation: 1,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF2C3E50),
          selectedItemColor: accentColor,
          unselectedItemColor: Colors.white70,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
        ),
        inputDecorationTheme: InputDecorationTheme(
            hintStyle: TextStyle(color: Colors.grey[400])),
      ),

      themeMode: ThemeMode.system,

      // Entry point is now LoginScreen
      home: LoginScreen(),
    );
  }
}

