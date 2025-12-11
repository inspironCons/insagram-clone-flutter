class AuthorProfileEntity {
  final String id;
  final String username;
  final String? avatarUrl;

  AuthorProfileEntity({
    required this.id,
    required this.username,
    this.avatarUrl,
  });

  factory AuthorProfileEntity.fromJson(Map<String, dynamic> json) {
    return AuthorProfileEntity(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      avatarUrl: json['avatar_url'],
    );
  }
}
