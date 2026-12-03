
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/repository.dart';

class GitHubService {
  static const String baseUrl = 'api.github.com';

  Future<List<Repository>> getTrending({
    required String language,
    required String period,
  }) async {
    // Calculate the starting date
    final now = DateTime.now();

    final days = switch (period) {
      'day' => 1,
      'week' => 7,
      'month' => 30,
      _ => 7,
    };

    final since = now.subtract(Duration(days: days));

    final date = [
      since.year.toString().padLeft(4, '0'),
      since.month.toString().padLeft(2, '0'),
      since.day.toString().padLeft(2, '0'),
    ].join('-');

    // Build the GitHub search query
    final query = 'language:$language pushed:>=$date';

    final uri = Uri.https(
      baseUrl,
      '/search/repositories',
      {
        'q': query,
        'sort': 'stars',
        'order': 'desc',
        'per_page': '10',
      },
    );

    // Send HTTP GET request
    final response = await http.get(
      uri,
      headers: {
        'Accept': 'application/vnd.github+json',
        'User-Agent': 'github-trending-flutter-lab',
      },
    );

    // Check HTTP response
    if (response.statusCode != 200) {
      throw Exception(
        'GitHub API error: ${response.statusCode} - ${response.body}',
      );
    }

    // Decode JSON response
    final data = jsonDecode(response.body) as Map<String, dynamic>;

    final items = data['items'] as List;

    // Convert JSON items into Repository objects
    return items
        .map((item) => Repository.fromJson(item))
        .toList();
  }
}
