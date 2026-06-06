import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class MediaDetailScreen extends StatefulWidget {
  final String mediaUrl;
  final bool isLocalMedia;
  final bool isVideo;

  const MediaDetailScreen({
    super.key,
    required this.mediaUrl,
    this.isLocalMedia = false,
    this.isVideo = false,
  });

  @override
  State<MediaDetailScreen> createState() => _MediaDetailScreenState();
}

class _MediaDetailScreenState extends State<MediaDetailScreen> {
  VideoPlayerController? _videoPlayerController;
  bool _isVideo = false;

  @override
  void initState() {
    super.initState();
    _checkMediaType();
  }

  void _checkMediaType() {
    if (widget.isVideo) {
      _isVideo = true;
      _initializeVideo();
      return;
    }
    
    final lowerCaseUrl = widget.mediaUrl.toLowerCase();
    if (lowerCaseUrl.endsWith('.mp4') ||
        lowerCaseUrl.endsWith('.mov') ||
        lowerCaseUrl.endsWith('.mkv') ||
        lowerCaseUrl.endsWith('.webm') ||
        lowerCaseUrl.endsWith('.avi') ||
        (widget.isLocalMedia && lowerCaseUrl.contains('video'))) {
      _isVideo = true;
      _initializeVideo();
    }
  }

  void _initializeVideo() {
    if (widget.isLocalMedia) {
      if (kIsWeb) {
        _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.mediaUrl));
      } else {
        _videoPlayerController = VideoPlayerController.file(File(widget.mediaUrl));
      }
    } else {
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.mediaUrl));
    }

    _videoPlayerController!.initialize().then((_) {
      setState(() {});
      _videoPlayerController!.play();
      _videoPlayerController!.setLooping(true);
    }).catchError((e) {
      debugPrint('Error initializing video: $e');
    });
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true,
      body: Center(
        child: _isVideo ? _buildVideoPlayer() : _buildImageViewer(),
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (_videoPlayerController == null || !_videoPlayerController!.value.isInitialized) {
      return const CircularProgressIndicator(color: Colors.white);
    }
    
    return GestureDetector(
      onTap: () {
        setState(() {
          if (_videoPlayerController!.value.isPlaying) {
            _videoPlayerController!.pause();
          } else {
            _videoPlayerController!.play();
          }
        });
      },
      child: AspectRatio(
        aspectRatio: _videoPlayerController!.value.aspectRatio,
        child: Stack(
          alignment: Alignment.center,
          children: [
            VideoPlayer(_videoPlayerController!),
            if (!_videoPlayerController!.value.isPlaying)
              const Icon(Icons.play_circle_fill, color: Colors.white70, size: 64),
          ],
        ),
      ),
    );
  }

  Widget _buildImageViewer() {
    return InteractiveViewer(
      panEnabled: true,
      minScale: 0.5,
      maxScale: 4,
      child: widget.isLocalMedia
          ? (kIsWeb
              ? Image.network(widget.mediaUrl)
              : Image.file(File(widget.mediaUrl)))
          : Image.network(widget.mediaUrl),
    );
  }
}
