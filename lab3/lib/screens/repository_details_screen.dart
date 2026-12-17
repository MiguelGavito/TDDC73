import 'package:flutter/material.dart';

import '../models/repository.dart';
import '../services/github_service.dart';

class RepositoryDetailsScreen extends StatefulWidget {
  final Repository repository;

  const RepositoryDetailsScreen({super.key, required this.repository});

  @override
  State<RepositoryDetailsScreen> createState() =>
      _RepositoryDetailsScreenState();
}

class _RepositoryDetailsScreenState extends State<RepositoryDetailsScreen> {
  final GitHubService _githubService = GitHubService();

  Map<String, String>? _details;

  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    try {
      final details = await _githubService.getRepositoryDetails(
        widget.repository.fullName,
      );

      if (!mounted) return;

      setState(() {
        _details = details;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _details = null;
        _isLoading = false;
        _error = 'Could not load repository details.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _error != null
                        ? Center(
                            child: Text(
                              _error!,
                              textAlign: TextAlign.center,
                            ),
                          )
                        : SingleChildScrollView(
                            child: Column(
                              children: [
                                const SizedBox(height: 24),
                                Text(
                                  widget.repository.name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 36),
                                ),
                                const SizedBox(height: 32),
                                Text(
                                  widget.repository.description,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(height: 48),
                                _detailRow(
                                  'License',
                                  _details!['license']!,
                                ),
                                _detailRow(
                                  'Commits',
                                  _details!['commits']!,
                                ),
                                _detailRow(
                                  'Branches',
                                  _details!['branches']!,
                                ),
                              ],
                            ),
                          ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 18))),
          Text(value, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
