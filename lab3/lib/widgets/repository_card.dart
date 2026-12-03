
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/repository.dart';

class RepositoryCard extends StatelessWidget {
  final Repository repository;

  const RepositoryCard({
    super.key,
    required this.repository,
  });

  Future<void> _openRepository() async {
    final uri = Uri.parse(repository.url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),
      child: InkWell(
        onTap: _openRepository,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      repository.fullName,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    repository.stars.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                repository.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  if (repository.language.isNotEmpty)
                    Text(
                      repository.language,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall,
                    ),

                  const Spacer(),

                  const Icon(
                    Icons.fork_right,
                    size: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(repository.forks.toString()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
