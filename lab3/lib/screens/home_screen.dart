
import 'package:flutter/material.dart';

import '../models/repository.dart';
import '../services/github_service.dart';
import '../widgets/filter_section.dart';
import '../widgets/repository_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GitHubService _githubService = GitHubService();

  String _selectedLanguage = 'python';
  String _selectedPeriod = 'week';

  List<Repository> _repositories = [];

  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();

    // Load repositories when the screen starts.
    _loadRepositories();
  }

  Future<void> _loadRepositories() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final repositories = await _githubService.getTrending(
        language: _selectedLanguage,
        period: _selectedPeriod,
      );

      // Sort repositories by total stars.
      repositories.sort(
        (a, b) => b.stars.compareTo(a.stars),
      );

      if (!mounted) return;

      setState(() {
        _repositories = repositories;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.toString();
        _isLoading = false;
      });
    }
  }

  void _changeLanguage(String language) {
    setState(() {
      _selectedLanguage = language;
    });

    _loadRepositories();
  }

  void _changePeriod(String period) {
    setState(() {
      _selectedPeriod = period;
    });

    _loadRepositories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GitHub Trending'),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Fixed filters at the top.
          FilterSection(
            selectedLanguage: _selectedLanguage,
            selectedPeriod: _selectedPeriod,
            onLanguageChanged: _changeLanguage,
            onPeriodChanged: _changePeriod,
          ),

          const Divider(height: 1),

          // Scrollable repository section.
          Expanded(
            child: _buildRepositoryList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRepositoryList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 40,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              Text(
                'Could not load repositories',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadRepositories,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }

    if (_repositories.isEmpty) {
      return const Center(
        child: Text('No repositories found.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _repositories.length,
      itemBuilder: (context, index) {
        final repository = _repositories[index];

        return RepositoryCard(
          repository: repository,
        );
      },
    );
  }
}
