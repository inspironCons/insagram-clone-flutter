import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart';

abstract class FunctionRepository {
  /// Mengambil data user dari endpoint /functions/v1/getByCode
  Future<UserEntity> getByCode();

  /// Mengambil data feed post instagram
  Future<List<PostEntity>> getListFeed({
    required int pageSize,
    required int page,
  });

  //post feed
  Future<PostEntity> createPost({
    required String caption,
    required String location,
    required String media,
  });

  /// Toggles like status for a post
  Future<bool> toggleLike({required String postId});
}
