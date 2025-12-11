import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:instagram_clone/features/auth/domain/entities/user_entity.dart';
import 'package:instagram_clone/features/core/network/dio_provider.dart';
import 'package:instagram_clone/features/function/domain/repositories/function_repository.dart';
import 'package:instagram_clone/features/profile/domain/usecases/get_profile_by_code_usecase.dart';

import '../../../function/data/repositories/function_repository_impl.dart';

part 'function_provider.g.dart';

// 1. Repository Provider
@riverpod
FunctionRepository functionRepository(Ref ref) {
  final dio = ref.read(dioProvider);
  return FunctionRepositoryImpl(dio);
}

// 2. UseCase Provider
@riverpod
GetProfileByCodeUseCase getProfileByCodeUseCase(Ref ref) {
  return GetProfileByCodeUseCase(ref.read(functionRepositoryProvider));
}

// 3. Controller (Future Provider) - Auto fetch data saat di-watch
@riverpod
Future<UserEntity> profileController(Ref ref) {
  final useCase = ref.read(getProfileByCodeUseCaseProvider);
  return useCase();
}
