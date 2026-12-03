
import 'package:flutter/material.dart';
import 'services/github_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final github = GitHubService();

  try {
    final repositories = await github.getTrending(
      language: 'python',
      period: 'week',
    );

    debugPrint('GitHub Trending - Python');

    for (final repo in repositories) {
      debugPrint('-------------------------');
      debugPrint('Name: ${repo.fullName}');
      debugPrint('Stars: ${repo.stars}');
      debugPrint('Description: ${repo.description}');
    }

  } catch (error) {
    debugPrint('Error: $error');
  }

  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('GitHub API test completed'),
        ),
      ),
    ),
  );
}
