import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:instagram_clone/features/auth/domain/usecases/login_usecase.dart';
import 'package:instagram_clone/features/auth/presentation/providers/register_provider.dart';

part 'login_provider.g.dart';

@riverpod
LoginUseCase loginUseCase(Ref ref) {
  return LoginUseCase(ref.read(authRepositoryProvider));
}

@riverpod
class LoginNotifier extends _$LoginNotifier {
  @override
  FutureOr<void> build() {
    return null;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final useCase = ref.read(loginUseCaseProvider);
      await useCase(email: email, password: password);
    });

    return !state.hasError;
  }
}
