import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart';
import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';

class GetListFeedUseCase {
  final FunctionRepository _repository;

  GetListFeedUseCase(this._repository);

  Future<List<PostEntity>> call({required int page, required int pageSize}) {
    return _repository.getListFeed(page: page, pageSize: pageSize);
  }
}
