import 'package:flutter/material.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const EditLedgerApp());
}

/// Root widget configuring the Material 3 Dark Theme for EditLedger
class EditLedgerApp extends StatelessWidget {
  const EditLedgerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EditLedger',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E111A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7B88FF),
          secondary: Color(0xFFF5B041),
          surface: Color(0xFF171C2B),
          error: Color(0xFFFF6B6B),
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0E111A),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}
