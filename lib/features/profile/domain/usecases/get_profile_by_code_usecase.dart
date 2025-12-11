import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';

class GetProfileByCodeUseCase {
  final FunctionRepository repository;

  GetProfileByCodeUseCase(this.repository);

  Future<UserEntity> call() {
    return repository.getByCode();
  }
}
