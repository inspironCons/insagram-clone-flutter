import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> registerAccount({
    required String email,
    required String username,
    required String password,
  });

  Future<UserEntity> login({
    required String email,
    required String password
  });
}
