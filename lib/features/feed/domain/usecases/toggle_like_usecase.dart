import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';

class ToggleLikeUseCase {
  final FunctionRepository _repository;

  ToggleLikeUseCase(this._repository);

  Future<bool> execute({required String postId}) async {
    return await _repository.toggleLike(postId: postId);
  }
}
