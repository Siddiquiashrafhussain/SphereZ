import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  _ReelsScreenState createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final List<ReelData> reels = [
    ReelData(
      videoPath:
          'assets/videos/AQMh3K6HOyLL4QfmHLxrJ4rSXLg2896NLKu0UEZk7EMvmeejlUa_DhJIyV4gyeocNG0zjJIvALAABEpBdfF1iHyd9wCtdsuR8ofm3Xs.mp4',
      username: '@creators_handle',
      userAvatar: 'https://i.pravatar.cc/150?img=1',
      caption: 'Capturing the magic of the golden hour in\nthe mountains. This is one of my favorite…',
      likes: 1200000,
      comments: 45000,
      isFollowing: false,
    ),
    ReelData(
      videoPath:
          'assets/videos/SaveVid.Net_AQPH4vh-Hvi2DUL-7NBXF4Dg_2UmaF9QUF_CeZK6uEJpod6NwS-dFQjN2xr4mqMqUYWgZb0BYS1IqSHgX7XcgU9Q7vpEG-NxwDnnbNY.mp4',
      username: '@dancer_pro',
      userAvatar: 'https://i.pravatar.cc/150?img=2',
      caption: 'Check out my dance moves! 💃',
      likes: 3456,
      comments: 512,
      isFollowing: true,
    ),
    ReelData(
      videoPath: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      username: '@google_demos',
      userAvatar: 'https://i.pravatar.cc/150?img=1',
      caption: 'Google Sample Video: For Bigger Blazes 🔥',
      likes: 98765,
      comments: 1234,
      isFollowing: false,
    ),
    ReelData(
      videoPath: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
      username: '@tech_reviews',
      userAvatar: 'https://i.pravatar.cc/150?img=2',
      caption: 'Taking a joyride with the latest tech! 🚗💨',
      likes: 45678,
      comments: 890,
      isFollowing: true,
    ),
    ReelData(
      videoPath: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
      username: '@animation_studio',
      userAvatar: 'https://i.pravatar.cc/150?img=1',
      caption: 'A classic animation sample: Elephants Dream 🐘',
      likes: 234567,
      comments: 5678,
      isFollowing: false,
    ),
  ];

  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Simulate loading more reels dynamically
  void _loadMoreReels() {
    setState(() {
      reels.addAll([
        ReelData(
          videoPath:
              'assets/videos/AQMh3K6HOyLL4QfmHLxrJ4rSXLg2896NLKu0UEZk7EMvmeejlUa_DhJIyV4gyeocNG0zjJIvALAABEpBdfF1iHyd9wCtdsuR8ofm3Xs.mp4',
          username: '@creators_handle',
          userAvatar: 'https://i.pravatar.cc/150?img=1',
          caption: 'Capturing the magic of the golden hour in\nthe mountains. This is one of my favorite…',
          likes: 1200000,
          comments: 45000,
          isFollowing: false,
        ),
        ReelData(
          videoPath:
              'assets/videos/SaveVid.Net_AQPH4vh-Hvi2DUL-7NBXF4Dg_2UmaF9QUF_CeZK6uEJpod6NwS-dFQjN2xr4mqMqUYWgZb0BYS1IqSHgX7XcgU9Q7vpEG-NxwDnnbNY.mp4',
          username: '@dancer_pro',
          userAvatar: 'https://i.pravatar.cc/150?img=2',
          caption: 'Check out my dance moves! 💃',
          likes: 3456,
          comments: 512,
          isFollowing: true,
        ),
        ReelData(
          videoPath: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
          username: '@google_demos',
          userAvatar: 'https://i.pravatar.cc/150?img=1',
          caption: 'Google Sample Video: For Bigger Blazes 🔥',
          likes: 98765,
          comments: 1234,
          isFollowing: false,
        ),
        ReelData(
          videoPath: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
          username: '@tech_reviews',
          userAvatar: 'https://i.pravatar.cc/150?img=2',
          caption: 'Taking a joyride with the latest tech! 🚗💨',
          likes: 45678,
          comments: 890,
          isFollowing: true,
        ),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(brightness: Brightness.dark),
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleSpacing: 16,
          title: Row(
            children: [
              const Icon(Icons.camera_alt_outlined, color: Colors.white),
              const SizedBox(width: 12),
              const Text(
                'Reels',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: reels.length + 1, // +1 for loading indicator
          onPageChanged: (index) {
            // Load more reels when the user reaches the end
            if (index == reels.length - 1) {
              _loadMoreReels();
            }
          },
          itemBuilder: (context, index) {
            if (index == reels.length) {
              // Show a loading indicator at the end
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            return InstagramReelItem(reel: reels[index]);
          },
        ),
      ),
    );
  }
}

class ReelData {
  final String videoPath;
  final String username;
  final String userAvatar;
  final String caption;
  final int likes;
  final int comments;
  final bool isFollowing;

  ReelData({
    required this.videoPath,
    required this.username,
    required this.userAvatar,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.isFollowing,
  });
}

class InstagramReelItem extends StatefulWidget {
  final ReelData reel;

  const InstagramReelItem({Key? key, required this.reel}) : super(key: key);

  @override
  _InstagramReelItemState createState() => _InstagramReelItemState();
}

class _InstagramReelItemState extends State<InstagramReelItem> {
  late VideoPlayerController _videoController;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    bool isNetwork = widget.reel.videoPath.startsWith('http');
    _videoController = isNetwork
        ? VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoPath))
        : VideoPlayerController.asset(widget.reel.videoPath);
        
    _videoController.initialize().then((_) {
      _videoController.setLooping(true);
      _videoController.play();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_videoController.value.isPlaying) {
        _videoController.pause();
        _isPlaying = false;
      } else {
        _videoController.play();
        _isPlaying = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _videoController.value.isInitialized
              ? VideoPlayer(_videoController)
              : const Center(child: CircularProgressIndicator()),
          if (!_isPlaying)
            Center(
              child: Icon(
                Icons.play_circle_outline,
                color: Colors.white.withOpacity(0.7),
                size: 80,
              ),
            ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.black.withOpacity(0.2),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.2, 0.4],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 16,
            right: 80,
            child: _BottomSection(reel: widget.reel),
          ),
          Positioned(
            right: 16,
            bottom: 24,
            child: _SideActions(reel: widget.reel),
          ),
        ],
      ),
    );
  }
}

class _BottomSection extends StatelessWidget {
  final ReelData reel;

  const _BottomSection({Key? key, required this.reel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 2),
                image: DecorationImage(
                  image: reel.userAvatar.startsWith('http') 
                      ? NetworkImage(reel.userAvatar) as ImageProvider
                      : AssetImage(reel.userAvatar),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                reel.username,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!reel.isFollowing) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Follow',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Text(
          reel.caption,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'Inter',
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(Icons.music_note, color: Colors.white70, size: 16),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Original Audio - Artist Name',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontFamily: 'Inter',
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SideActions extends StatelessWidget {
  final ReelData reel;

  const _SideActions({Key? key, required this.reel}) : super(key: key);

  Widget _buildAction(IconData icon, String text) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              width: 48,
              height: 48,
              color: Colors.black.withOpacity(0.2),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
          ),
        ),
        if (text.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'Inter',
            ),
          ),
        ]
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildAction(CupertinoIcons.heart, _formatCount(reel.likes)),
        const SizedBox(height: 20),
        _buildAction(CupertinoIcons.chat_bubble, _formatCount(reel.comments)),
        const SizedBox(height: 20),
        _buildAction(CupertinoIcons.paperplane, 'Share'),
        const SizedBox(height: 20),
        _buildAction(CupertinoIcons.bookmark, 'Save'),
        const SizedBox(height: 20),
        _buildAction(CupertinoIcons.ellipsis_vertical, ''),
        const SizedBox(height: 20),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
            image: DecorationImage(
              image: reel.userAvatar.startsWith('http') 
                  ? NetworkImage(reel.userAvatar) as ImageProvider
                  : AssetImage(reel.userAvatar),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
