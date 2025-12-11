import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart';
import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';

class CreatePostUseCase {
  final FunctionRepository _repository;

  CreatePostUseCase(this._repository);

  Future<PostEntity> execute({
    required String caption,
    required String location,
    required String media,
  }) async {
    return await _repository.createPost(
      caption: caption,
      location: location,
      media: media,
    );
  }
}