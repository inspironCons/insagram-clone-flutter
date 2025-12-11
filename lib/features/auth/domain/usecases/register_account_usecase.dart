import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/auth/domain/repositories/auth_repository.dart';

class RegisterAccountUseCase {
  final AuthRepository repository;

  RegisterAccountUseCase(this.repository);

  Future<UserEntity> call({
    required String email,
    required String username,
    required String password,
  }) {
    return repository.registerAccount(
      email: email,
      username: username,
      password: password,
    );
  }
}
