import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Ensure flutter_riverpod is imported
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart'; // Import go_router
import 'package:instagram_clone/features/core/theme/app_design_tokens.dart';
import 'package:instagram_clone/features/feed/domain/entities/post_entity.dart';
import 'package:instagram_clone/features/feed/presentation/providers/feed_provider.dart';
import 'package:instagram_clone/features/feed/domain/usecases/toggle_like_usecase.dart'; // Import ToggleLikeUseCase
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';


class HomeTab extends ConsumerStatefulWidget { // Change to ConsumerStatefulWidget
  const HomeTab({super.key});

  @override
  ConsumerState<HomeTab> createState() => _HomeTabState(); // Change to ConsumerState
}

class _HomeTabState extends ConsumerState<HomeTab> { // Change to ConsumerState
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      // Near the bottom (within 200px), fetch next page
      ref.read(feedControllerProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) { // Remove WidgetRef ref from here
    final feedAsync = ref.watch(feedControllerProvider); // Watch the new FeedController

    return Scaffold(
      backgroundColor: AppColors.primaryBackground(context),
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground(context),
        elevation: 0,
        title: Text(
          'Instagram',
          style: AppTextStyles.logo(context).copyWith(fontSize: 32),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await context.pushNamed('camera');
            },
            icon: Icon(
              Icons.add_box_outlined,
              color: AppColors.textPrimary(context),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.favorite_border,
              color: AppColors.textPrimary(context),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.message_outlined,
              color: AppColors.textPrimary(context),
            ),
          ),
        ],
      ),
      body: feedAsync.when(
        skipLoadingOnReload: true,
        data: (posts) {
          if (posts.isEmpty && !feedAsync.isLoading) { // Check isLoading to differentiate no posts from initial load
            return Center(
              child: Text(
                'No posts yet',
                style: AppTextStyles.bodyText(context),
              ),
            );
          }
          return ListView.builder(
            controller: _scrollController, // Assign scroll controller
            itemCount: posts.length + (feedAsync.isLoading ? 1 : 0), // Add 1 for loading indicator
            itemBuilder: (context, index) {
              if (index < posts.length) {
                return PostItem(post: posts[index]);
              } else {
                return const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text(
            'Error: $error',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ),
    );
  }
}


class PostItem extends ConsumerStatefulWidget { // Changed to ConsumerStatefulWidget
  final PostEntity post;

  const PostItem({super.key, required this.post});

  @override
  ConsumerState<PostItem> createState() => _PostItemState(); // Changed to ConsumerState
}

class _PostItemState extends ConsumerState<PostItem> { // Changed to ConsumerState
  late bool _isLiked;
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.post.isLiked;
    _likesCount = widget.post.likesCount;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 16,
                backgroundImage: widget.post.authorProfile.avatarUrl != null
                    ? CachedNetworkImageProvider(widget.post.authorProfile.avatarUrl!)
                    : null,
                backgroundColor: Colors.grey,
                child: widget.post.authorProfile.avatarUrl == null
                    ? const Icon(Icons.person, color: Colors.white, size: 16)
                    : null,
              ),
              const SizedBox(width: 10),
              // Username & Address
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.post.authorProfile.username,
                    style: AppTextStyles.bodyText(context).copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (widget.post.langlot != null && widget.post.langlot!.isNotEmpty)
                    LocationText(langlot: widget.post.langlot!),
                ],
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.more_vert, color: AppColors.textPrimary(context)),
              ),
            ],
          ),
        ),
        // Media
        MediaWidget(
          mediaUrl: widget.post.mediaUrl,
          mediaType: widget.post.mediaType,
        ),
        // Actions
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              GestureDetector(
                onTap: () async {
                  final previousLikedState = _isLiked;
                  final previousLikesCount = _likesCount;

                  setState(() {
                    _isLiked = !_isLiked;
                    _likesCount += _isLiked ? 1 : -1;
                  });

                  try {
                    await ref.read(toggleLikeUseCaseProvider).execute(postId: widget.post.id);
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error toggling like: $e')),
                      );
                      setState(() {
                        _isLiked = previousLikedState;
                        _likesCount = previousLikesCount;
                      });
                    }
                  }
                },
                child: Icon(
                  _isLiked ? Icons.favorite : Icons.favorite_border,
                  color: _isLiked ? Colors.red : AppColors.textPrimary(context),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.chat_bubble_outline,
                color: AppColors.textPrimary(context),
                size: 28,
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.send_outlined,
                color: AppColors.textPrimary(context),
                size: 28,
              ),
              const Spacer(),
              Icon(
                Icons.bookmark_border,
                color: AppColors.textPrimary(context),
                size: 28,
              ),
            ],
          ),
        ),
        // Likes Count
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '$_likesCount likes', // Use local likesCount
            style: AppTextStyles.bodyText(context).copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: GestureDetector(
            onTap: () {
              // TODO: Implement action on tapping caption (e.g., navigate to post details or expand caption)
              debugPrint('Caption tapped for post: ${widget.post.id}');
            },
            child: RichText(
              text: TextSpan(
                style: AppTextStyles.bodyText(context),
                children: [
                  TextSpan(
                    text: '${widget.post.authorProfile.username} ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: widget.post.caption),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class LocationText extends StatefulWidget {
  final String langlot;

  const LocationText({super.key, required this.langlot});

  @override
  State<LocationText> createState() => _LocationTextState();
}

class _LocationTextState extends State<LocationText> {
  String? _address;

  @override
  void initState() {
    super.initState();
    _getAddress();
  }

  Future<void> _getAddress() async {
    try {
      final parts = widget.langlot.split('|');
      if (parts.length == 2) {
        final lat = double.tryParse(parts[0]);
        final lng = double.tryParse(parts[1]);

        if (lat != null && lng != null) {
          List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
          if (placemarks.isNotEmpty) {
            final place = placemarks.first;
            // Format: Locality, Country (e.g., "Jakarta, Indonesia")
            String address = '';
            if (place.locality != null && place.locality!.isNotEmpty) {
              address += place.locality!;
            }
            if (place.country != null && place.country!.isNotEmpty) {
              if (address.isNotEmpty) address += ', ';
              address += place.country!;
            }
            if (mounted) {
              setState(() {
                _address = address;
              });
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Error parsing location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_address == null) return const SizedBox.shrink();
    return Text(
      _address!,
      style: AppTextStyles.footerText(context),
    );
  }
}


class MediaWidget extends StatelessWidget {
  final String mediaUrl;
  final String mediaType;

  const MediaWidget({
    super.key,
    required this.mediaUrl,
    required this.mediaType,
  });

  @override
  Widget build(BuildContext context) {
    if (mediaType == 'video') {
      return VideoPostItem(videoUrl: mediaUrl);
    } else {
      return CachedNetworkImage(
        imageUrl: mediaUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 300,
          color: Colors.grey[300],
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          height: 300,
          color: Colors.grey[300],
          child: const Icon(Icons.error),
        ),
      );
    }
  }
}

class VideoPostItem extends StatefulWidget {
  final String videoUrl;

  const VideoPostItem({super.key, required this.videoUrl});

  @override
  State<VideoPostItem> createState() => _VideoPostItemState();
}

class _VideoPostItemState extends State<VideoPostItem> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
          _controller.setLooping(true);
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.videoUrl),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.6) {
          if (_isInitialized && !_controller.value.isPlaying) {
            _controller.play();
          }
        } else {
          if (_isInitialized && _controller.value.isPlaying) {
            _controller.pause();
          }
        }
      },
      child: GestureDetector(
        onTap: _togglePlay,
        child: AspectRatio(
          aspectRatio: _isInitialized ? _controller.value.aspectRatio : 1,
          child: Stack(
            alignment: Alignment.center,
            children: [
              _isInitialized
                  ? VideoPlayer(_controller)
                  : Container(color: Colors.black12, child: const Center(child: CircularProgressIndicator())),
              if (_isInitialized && !_controller.value.isPlaying)
                const Icon(Icons.play_circle_fill, color: Colors.white70, size: 50),
            ],
          ),
        ),
      ),
    );
  }
}