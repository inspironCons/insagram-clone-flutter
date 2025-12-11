import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:instagram_clone/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:instagram_clone/features/auth/domain/repositories/auth_repository.dart';
import 'package:instagram_clone/features/auth/domain/usecases/register_account_usecase.dart';
import 'package:instagram_clone/features/core/services/token_storage_service.dart';

part 'register_provider.g.dart';

// 1. Provider untuk Repository
@riverpod
AuthRepository authRepository(Ref ref) {
  final tokenStorage = ref.read(tokenStorageServiceProvider);
  return AuthRepositoryImpl(tokenStorage);
}

// 2. Provider untuk UseCase
@riverpod
RegisterAccountUseCase registerAccountUseCase(Ref ref) {
  return RegisterAccountUseCase(ref.read(authRepositoryProvider));
}

// 3. State Notifier (Controller) untuk UI
@riverpod
class RegisterNotifier extends _$RegisterNotifier {
  @override
  FutureOr<void> build() {
    // Initial state is null (idle)
    return null;
  }

  Future<bool> register({
    required String email,
    required String username,
    required String password,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(registerAccountUseCaseProvider);
      await useCase(email: email, username: username, password: password);
    });

    return !state.hasError;
  }
}
