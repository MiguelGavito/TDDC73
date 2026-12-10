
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

  @override
  void initState() {
    super.initState();

    // Load repositories when the screen starts.
    _loadRepositories();
  }

  Future<void> _loadRepositories() async {
    setState(() {
      _isLoading = true;
    });

    final repositories = await _githubService.getTrending(
      language: _selectedLanguage,
      period: _selectedPeriod,
    );

    // Sort repositories by total stars.
    repositories.sort(
      (a, b) => b.stars.compareTo(a.stars),
    );

    // Mira si el widget sigue montado antes de actualizar el estado para evitar errores 
    // si el usuario navega fuera de la pantalla mientras se cargan los datos.
    if (!mounted) return;

    setState(() {
      _repositories = repositories;
      _isLoading = false;
    });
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