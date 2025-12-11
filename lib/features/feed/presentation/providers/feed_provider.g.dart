// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getListFeedUseCase)
const getListFeedUseCaseProvider = GetListFeedUseCaseProvider._();

final class GetListFeedUseCaseProvider
    extends
        $FunctionalProvider<
          GetListFeedUseCase,
          GetListFeedUseCase,
          GetListFeedUseCase
        >
    with $Provider<GetListFeedUseCase> {
  const GetListFeedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getListFeedUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getListFeedUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetListFeedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetListFeedUseCase create(Ref ref) {
    return getListFeedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetListFeedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetListFeedUseCase>(value),
    );
  }
}

String _$getListFeedUseCaseHash() =>
    r'bd9cbddfdc51306fe27c2808b61c182b107c16ca';

@ProviderFor(createPostUseCase)
const createPostUseCaseProvider = CreatePostUseCaseProvider._();

final class CreatePostUseCaseProvider
    extends
        $FunctionalProvider<
          CreatePostUseCase,
          CreatePostUseCase,
          CreatePostUseCase
        >
    with $Provider<CreatePostUseCase> {
  const CreatePostUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createPostUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createPostUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreatePostUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreatePostUseCase create(Ref ref) {
    return createPostUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreatePostUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreatePostUseCase>(value),
    );
  }
}

String _$createPostUseCaseHash() => r'44c218900d5ea1ac492b160ebff4f0c4f4bf191e';

@ProviderFor(toggleLikeUseCase)
const toggleLikeUseCaseProvider = ToggleLikeUseCaseProvider._();

final class ToggleLikeUseCaseProvider
    extends
        $FunctionalProvider<
          ToggleLikeUseCase,
          ToggleLikeUseCase,
          ToggleLikeUseCase
        >
    with $Provider<ToggleLikeUseCase> {
  const ToggleLikeUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleLikeUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleLikeUseCaseHash();

  @$internal
  @override
  $ProviderElement<ToggleLikeUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ToggleLikeUseCase create(Ref ref) {
    return toggleLikeUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToggleLikeUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToggleLikeUseCase>(value),
    );
  }
}

String _$toggleLikeUseCaseHash() => r'09f9d2e6eb39861e865b7cd20ed8df28811ba1a9';

@ProviderFor(CreatePostController)
const createPostControllerProvider = CreatePostControllerProvider._();

final class CreatePostControllerProvider
    extends $NotifierProvider<CreatePostController, AsyncValue<PostEntity?>> {
  const CreatePostControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createPostControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createPostControllerHash();

  @$internal
  @override
  CreatePostController create() => CreatePostController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<PostEntity?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<PostEntity?>>(value),
    );
  }
}

String _$createPostControllerHash() =>
    r'87cf0629858ed91b758eac92b4d5f84c45b6c767';

abstract class _$CreatePostController
    extends $Notifier<AsyncValue<PostEntity?>> {
  AsyncValue<PostEntity?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<PostEntity?>, AsyncValue<PostEntity?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PostEntity?>, AsyncValue<PostEntity?>>,
              AsyncValue<PostEntity?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(FeedController)
const feedControllerProvider = FeedControllerProvider._();

final class FeedControllerProvider
    extends $AsyncNotifierProvider<FeedController, List<PostEntity>> {
  const FeedControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedControllerHash();

  @$internal
  @override
  FeedController create() => FeedController();
}

String _$feedControllerHash() => r'eb62a037a93909d3479b5a7c913cf9b1aec8a7f1';

abstract class _$FeedController extends $AsyncNotifier<List<PostEntity>> {
  FutureOr<List<PostEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<PostEntity>>, List<PostEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PostEntity>>, List<PostEntity>>,
              AsyncValue<List<PostEntity>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
