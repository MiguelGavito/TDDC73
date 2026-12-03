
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

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      home: const HomeScreen(),
    );
  }
}
