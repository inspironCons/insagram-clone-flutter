import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart'; // Import PostEntity
import 'package:instagram_clone/features/feed/domain/usecases/create_post_usecase.dart'; // Import CreatePostUseCase
import 'package:instagram_clone/features/feed/domain/usecases/get_list_feed_usecase.dart';
import 'package:instagram_clone/features/feed/domain/usecases/toggle_like_usecase.dart'; // Import ToggleLikeUseCase
import 'package:instagram_clone/features/profile/presentation/providers/function_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Ensure this import is present

part 'feed_provider.g.dart';

@riverpod
GetListFeedUseCase getListFeedUseCase(Ref ref) {
  final repository = ref.watch(functionRepositoryProvider);
  return GetListFeedUseCase(repository);
}

// Add CreatePostUseCaseProvider
@riverpod
CreatePostUseCase createPostUseCase(Ref ref) {
  final repository = ref.watch(functionRepositoryProvider);
  return CreatePostUseCase(repository);
}

// Add ToggleLikeUseCaseProvider
@riverpod
ToggleLikeUseCase toggleLikeUseCase(Ref ref) {
  final repository = ref.watch(functionRepositoryProvider);
  return ToggleLikeUseCase(repository);
}

@riverpod
class CreatePostController extends _$CreatePostController {
  @override
  AsyncValue<PostEntity?> build() => const AsyncValue.data(null); // Initial state

  Future<void> createPost({
    required String caption,
    required String location,
    required String media,
  }) async {
    state = const AsyncValue.loading();
    try {
      final post = await ref.read(createPostUseCaseProvider).execute(
        caption: caption,
        location: location,
        media: media,
      );
      state = AsyncValue.data(post);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow; // Re-throw to propagate error to listeners
    }
  }
}

@riverpod
class FeedController extends _$FeedController {
  int _currentPage = 1;
  static const int _pageSize = 10;
  bool _hasMore = true; // Indicates if there are more posts to load

  @override
  Future<List<PostEntity>> build() async {
    _currentPage = 1;
    _hasMore = true;
    final useCase = ref.watch(getListFeedUseCaseProvider);
    final initialPosts = await useCase(page: _currentPage, pageSize: _pageSize);
    if (initialPosts.length < _pageSize) {
      _hasMore = false; // No more data than the first page
    }
    return initialPosts;
  }

  Future<void> fetchNextPage() async {
    // Check state.isRefreshing or state.isReloading instead of state.isLoading
    if (state.isLoading || !state.hasValue || !_hasMore) {
      return; // Already loading, no initial data, or no more items
    }

    final previousData = state.value!;
    state = AsyncValue<List<PostEntity>>.loading().whenData((_) => previousData); // Keep previous data while loading more

    try {
      _currentPage++;
      final useCase = ref.watch(getListFeedUseCaseProvider);
      final newPosts = await useCase(page: _currentPage, pageSize: _pageSize);

      if (newPosts.length < _pageSize) {
        _hasMore = false; // No more data to load
      }

      state = AsyncValue.data([...state.value!, ...newPosts]); // Append new posts
    } catch (e, st) {
      _currentPage--; // Revert page on error
      state = AsyncValue<List<PostEntity>>.error(e, st,).whenData((_) => previousData); // Keep previous data on error
    }
  }

  // Method to check if more items can be loaded (for UI)
  bool get hasMore => _hasMore;
}


