import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import flutter_riverpod
import 'package:go_router/go_router.dart';
import 'package:instagram_clone/features/feed/presentation/providers/feed_provider.dart'; // Import feed_provider
import 'package:video_player/video_player.dart';

class CreatePostScreen extends ConsumerStatefulWidget { // Change to ConsumerStatefulWidget
  final String filePath;
  final String fileType; // 'image' or 'video'

  const CreatePostScreen({
    super.key,
    required this.filePath,
    required this.fileType,
  });

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState(); // Change to ConsumerState
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> { // Change to ConsumerState
  final TextEditingController _captionController = TextEditingController();
  VideoPlayerController? _videoController;
  bool _isUploading = false;
  String? _location;
  String? _coordinate;

  @override
  void initState() {
    super.initState();
    if (widget.fileType == 'video') {
      _videoController = VideoPlayerController.file(File(widget.filePath))
        ..initialize().then((_) {
          setState(() {}); // Update to show first frame
          _videoController?.setLooping(true);
          _videoController?.play();
        });
    }
  }

  @override
  void dispose() {
    _captionController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _sharePost() async {
    if (_isUploading) return;

    setState(() {
      _isUploading = true;
    });

    try {
      await ref.read(createPostUseCaseProvider).execute(
        caption: _captionController.text,
        location: _coordinate ?? '',
        media: widget.filePath,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post shared successfully!')),
        );
        ref.invalidate(feedControllerProvider);
        context.goNamed('main');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error sharing post: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Post',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: _isUploading ? null : _sharePost,
            child: _isUploading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Share',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (_isUploading) const LinearProgressIndicator(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Media Thumbnail
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      image: widget.fileType == 'image'
                          ? DecorationImage(
                              image: FileImage(File(widget.filePath)),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: widget.fileType == 'video'
                        ? (_videoController != null &&
                                _videoController!.value.isInitialized
                            ? AspectRatio(
                                aspectRatio: _videoController!.value.aspectRatio,
                                child: VideoPlayer(_videoController!),
                              )
                            : const Center(child: CircularProgressIndicator()))
                        : null,
                  ),
                  const SizedBox(width: 12),
                  // Caption Input
                  Expanded(
                    child: TextField(
                      controller: _captionController,
                      decoration: const InputDecoration(
                        hintText: 'Write a caption...',
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      keyboardType: TextInputType.multiline,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Option: Add Location
            ListTile(
              title: const Text('Add Location'),
              subtitle: _location != null
                  ? Text(
                      _location!,
                      style: const TextStyle(color: Colors.blue),
                    )
                  : null,
              leading: const Icon(Icons.location_on_outlined),
              trailing: _location != null
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          _location = null;
                          _coordinate = null; // Clear coordinate as well
                        });
                      },
                    )
                  : const Icon(Icons.chevron_right),
              onTap: () async {
                final result = await context.pushNamed('location_search');

                if (result != null && result is Map<String, dynamic>) {
                  final address = result['address'];
                  final coordinate = result['coordinate'];

                  // Lakukan sesuatu dengan address dan coordinate
                  setState(() {
                    _location = address;
                    _coordinate = coordinate;
                  });
                }
              },
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
