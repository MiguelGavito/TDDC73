
import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const GitHubTrendingApp());
}

class GitHubTrendingApp extends StatelessWidget {
  const GitHubTrendingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GitHub Trending',
      debugShowCheckedModeBanner: false,
      
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF202020),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFBDBDBD),
          onPrimary: Color(0xFF202020),
          secondary: Color(0xFFBDBDBD),
          surface: Color(0xFF303030),
          onSurface: Color(0xFFE0E0E0),
          outline: Color(0xFF555555),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF202020),
          foregroundColor: Color(0xFFE0E0E0),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF303030),
          surfaceTintColor: Colors.transparent,
        ),
      ),

      home: const HomeScreen(),
    );
  }
}
