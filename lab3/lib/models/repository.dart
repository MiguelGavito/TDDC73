
class Repository {
  final String name;
  final String fullName;
  final String description;
  final int stars;
  final int forks;
  final String language;
  final String url;
  final String ownerAvatar;

  Repository({
    required this.name,
    required this.fullName,
    required this.description,
    required this.stars,
    required this.forks,
    required this.language,
    required this.url,
    required this.ownerAvatar,
  });

  factory Repository.fromJson(Map<String, dynamic> json) {
    final owner = json['owner'];

    return Repository(
      name: json['name'] ?? '',
      fullName: json['full_name'] ?? '',
      description: json['description'] ?? 'No description',
      stars: json['stargazers_count'] ?? 0,
      forks: json['forks_count'] ?? 0,
      language: json['language'] ?? 'Unknown',
      url: json['html_url'] ?? '',
      ownerAvatar: owner is Map<String, dynamic>
          ? owner['avatar_url'] as String? ?? ''
          : '',
    );
  }
}
