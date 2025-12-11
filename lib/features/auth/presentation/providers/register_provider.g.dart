// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepository)
const authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  const AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'd71d1e1719b68dda99b13d0a47bcec8fa943651f';

@ProviderFor(registerAccountUseCase)
const registerAccountUseCaseProvider = RegisterAccountUseCaseProvider._();

final class RegisterAccountUseCaseProvider
    extends
        $FunctionalProvider<
          RegisterAccountUseCase,
          RegisterAccountUseCase,
          RegisterAccountUseCase
        >
    with $Provider<RegisterAccountUseCase> {
  const RegisterAccountUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerAccountUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerAccountUseCaseHash();

  @$internal
  @override
  $ProviderElement<RegisterAccountUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RegisterAccountUseCase create(Ref ref) {
    return registerAccountUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisterAccountUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisterAccountUseCase>(value),
    );
  }
}

String _$registerAccountUseCaseHash() =>
    r'998744b5abbcd924799230dd7238c24a223c484a';

@ProviderFor(RegisterNotifier)
const registerProvider = RegisterNotifierProvider._();

final class RegisterNotifierProvider
    extends $AsyncNotifierProvider<RegisterNotifier, void> {
  const RegisterNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerNotifierHash();

  @$internal
  @override
  RegisterNotifier create() => RegisterNotifier();
}

String _$registerNotifierHash() => r'188b2c3f0cfe9b694c22ab933759034487926894';

abstract class _$RegisterNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
