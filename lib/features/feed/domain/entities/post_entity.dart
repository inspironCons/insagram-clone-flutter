import 'package:instagram_clone/features/feed/domain/entities/author_profile_entity.dart';

class PostEntity {
  final String id;
  final String caption;
  final String mediaUrl;
  final String mediaType;
  final String? langlot; // Tambahkan field langlot
  final DateTime createdAt;
  final int likesCount;
  final AuthorProfileEntity authorProfile;
  final bool isLiked;

  PostEntity({
    required this.id,
    required this.caption,
    required this.mediaUrl,
    required this.mediaType,
    this.langlot, // Jadikan opsional
    required this.createdAt,
    required this.likesCount,
    required this.authorProfile,
    required this.isLiked,
  });

  factory PostEntity.fromJson(Map<String, dynamic> json) {
    return PostEntity(
      id: json['id'] ?? '',
      caption: json['caption'] ?? '',
      mediaUrl: json['media_url'] ?? '',
      mediaType: json['media_type'] ?? '',
      langlot: json['langlot'], // Ambil dari JSON, bisa null
      createdAt: DateTime.parse(json['created_at']),
      likesCount: json['likes_count'] ?? 0,
      authorProfile: AuthorProfileEntity.fromJson(json['author_profile'] ?? {}),
      isLiked: json['is_liked'] ?? false,
    );
  }
}
