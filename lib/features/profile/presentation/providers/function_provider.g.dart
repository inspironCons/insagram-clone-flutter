// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'function_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(functionRepository)
const functionRepositoryProvider = FunctionRepositoryProvider._();

final class FunctionRepositoryProvider
    extends
        $FunctionalProvider<
          FunctionRepository,
          FunctionRepository,
          FunctionRepository
        >
    with $Provider<FunctionRepository> {
  const FunctionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'functionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$functionRepositoryHash();

  @$internal
  @override
  $ProviderElement<FunctionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FunctionRepository create(Ref ref) {
    return functionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FunctionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FunctionRepository>(value),
    );
  }
}

String _$functionRepositoryHash() =>
    r'83bbebf32c48bec7ff0fb7093919d7f720faffec';

@ProviderFor(getProfileByCodeUseCase)
const getProfileByCodeUseCaseProvider = GetProfileByCodeUseCaseProvider._();

final class GetProfileByCodeUseCaseProvider
    extends
        $FunctionalProvider<
          GetProfileByCodeUseCase,
          GetProfileByCodeUseCase,
          GetProfileByCodeUseCase
        >
    with $Provider<GetProfileByCodeUseCase> {
  const GetProfileByCodeUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProfileByCodeUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProfileByCodeUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProfileByCodeUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProfileByCodeUseCase create(Ref ref) {
    return getProfileByCodeUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProfileByCodeUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProfileByCodeUseCase>(value),
    );
  }
}

String _$getProfileByCodeUseCaseHash() =>
    r'5375640413857ed1ff53c1ddb2eb6e03bb961ec6';

@ProviderFor(profileController)
const profileControllerProvider = ProfileControllerProvider._();

final class ProfileControllerProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserEntity>,
          UserEntity,
          FutureOr<UserEntity>
        >
    with $FutureModifier<UserEntity>, $FutureProvider<UserEntity> {
  const ProfileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileControllerHash();

  @$internal
  @override
  $FutureProviderElement<UserEntity> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<UserEntity> create(Ref ref) {
    return profileController(ref);
  }
}

String _$profileControllerHash() => r'e44c2759c2356f9b2a50bca2228589287fa7d65f';
