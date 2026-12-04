
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/repository.dart';

class GitHubService {
  static const String baseUrl = 'api.github.com';

  static const int maxPerPage = 100;

  static const Map<String, String> _headers = {
    'Accept': 'application/vnd.github+json',
    'User-Agent': 'github-trending-flutter-lab',
  };

  /*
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
      'commits': _itemCount(commitsResponse, commits.length),
      'branches': _itemCount(branchesResponse, branches.length),
    };
  }

  String _itemCount(http.Response response, int fallback) {
    final linkHeader = response.headers['link'] ?? '';
    final lastPage = RegExp(r'[?&]page=(\d+)[^>]*>; rel="last"')
        .firstMatch(linkHeader);
    return lastPage?.group(1) ?? fallback.toString();
  }
  */

  Future<Map<String, String>> getRepositoryDetails(String fullName) async {
    final repositoryUri = Uri.https(baseUrl, '/repos/$fullName');
    final commitsUri = Uri.https(
      baseUrl,
      '/repos/$fullName/commits',
      {'per_page': '$maxPerPage'},
    );
    final branchesUri = Uri.https(
      baseUrl,
      '/repos/$fullName/branches',
      {'per_page': '$maxPerPage'},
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
      'commits': _countText(commits.length),
      'branches': _countText(branches.length),
    };
  }
 
  // If the page is full there may be more items, so show "100+"
  String _countText(int count) {
    return count == maxPerPage ? '$maxPerPage+' : '$count';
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
