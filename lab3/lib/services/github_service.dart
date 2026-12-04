import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/repository.dart';

class GitHubService {
  static const String baseUrl = 'api.github.com';

  static const Map<String, String> _headers = {
    'Accept': 'application/vnd.github+json',
    'User-Agent': 'github-trending-flutter-lab',
  };

  Future<Map<String, String>> getRepositoryDetails(String fullName) async {
    final repositoryUri = Uri.https(baseUrl, '/repos/$fullName');
    final commitsUri = Uri.https(
      baseUrl,
      '/repos/$fullName/commits',
      {'per_page': '1'},
    );
    final branchesUri = Uri.https(
      baseUrl,
      '/repos/$fullName/branches',
      {'per_page': '1'},
    );

    final responses = await Future.wait([
      http.get(repositoryUri, headers: _headers),
      http.get(commitsUri, headers: _headers),
      http.get(branchesUri, headers: _headers),
    ]);
    final repositoryResponse = responses[0];
    final commitsResponse = responses[1];
    final branchesResponse = responses[2];

    if (responses.any((response) => response.statusCode != 200)) {
      throw Exception('Could not load repository details from GitHub.');
    }

    final repository = jsonDecode(repositoryResponse.body) as Map<String, dynamic>;
    final license = repository['license'] as Map<String, dynamic>?;
    final commits = jsonDecode(commitsResponse.body) as List<dynamic>;
    final branches = jsonDecode(branchesResponse.body) as List<dynamic>;

    return {
      'license': license?['spdx_id'] as String? ?? license?['name'] as String? ?? 'None',
      'commits': _countFromLastPage(commitsResponse, commits.length),
      'branches': _countFromLastPage(branchesResponse, branches.length),
    };
  }

  // With per_page=1 every page has one item, so the number of the
  // last page is the total number of items.
  // Example "link" header sent by GitHub:
  // <...?per_page=1&page=2>; rel="next", <...?per_page=1&page=251>; rel="last"
  String _countFromLastPage(http.Response response, int itemsInPage) {
    final link = response.headers['link'];

    // No "link" header: everything fits in one page
    if (link == null) return '$itemsInPage';

    for (final part in link.split(',')) {
      if (part.contains('rel="last"')) {
        // Take the URL between < and > and read its "page" parameter
        final url = part.substring(part.indexOf('<') + 1, part.indexOf('>'));
        return Uri.parse(url).queryParameters['page'] ?? '$itemsInPage';
      }
    }

    return '$itemsInPage';
  }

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
      headers: _headers,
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
    return items.map((item) => Repository.fromJson(item)).toList();
  }
}