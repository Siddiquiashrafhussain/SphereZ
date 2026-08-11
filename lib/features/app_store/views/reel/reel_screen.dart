import 'dart:io';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/common/widgets/follow_button.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/features/app_store/views/create/create_screen.dart';
import 'package:sphere/features/app_store/views/reel/widgets/comment_bottom_sheet.dart';
import 'package:sphere/features/app_store/views/reel/widgets/share_bottom_sheet.dart';
class ReelsScreen extends StatefulWidget {
  final bool showBackButton;
  final int initialIndex;

  const ReelsScreen({super.key, this.showBackButton = false, this.initialIndex = 0});

  @override
  _ReelsScreenState createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final FeedController feedController = Get.put(FeedController());

  final List<ReelData> mockReels = [
    ReelData(
      videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-tree-with-yellow-flowers-1173-large.mp4',
      username: '@nature_lover',
      userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: 'Capturing the magic of the golden hour in\nthe mountains. This is one of my favorite…',
      likes: 1200000,
      comments: 45000,
      isFollowing: false,
    ),
    ReelData(
      videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-mother-with-her-little-daughter-eating-a-marshmallow-in-nature-39764-large.mp4',
      username: '@family_time',
      userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: 'Sweet moments in nature! 🏕️🍡',
      likes: 3456,
      comments: 512,
      isFollowing: true,
    ),
    ReelData(
      videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-taking-photos-from-different-angles-of-a-model-34421-large.mp4',
      username: '@photo_pro',
      userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: 'Behind the scenes of today\'s photoshoot 📸',
      likes: 98765,
      comments: 1234,
      isFollowing: false,
    ),
    ReelData(
      videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-girl-in-neon-sign-1232-large.mp4',
      username: '@city_vibes',
      userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: 'Neon lights and city nights 🌃✨',
      likes: 45678,
      comments: 890,
      isFollowing: true,
    ),
    ReelData(
      videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-winter-fashion-cold-season-1615-large.mp4',
      username: '@fashion_daily',
      userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: 'Winter fashion essentials ❄️🧣',
      likes: 234567,
      comments: 5678,
      isFollowing: false,
    ),
  ];

  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Simulate loading more reels dynamically
  void _loadMoreReels() {
    setState(() {
      mockReels.addAll([
        ReelData(
          videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-tree-with-yellow-flowers-1173-large.mp4',
          username: '@nature_lover',
          userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          caption: 'Capturing the magic of the golden hour in\nthe mountains. This is one of my favorite…',
          likes: 1200000,
          comments: 45000,
          isFollowing: false,
        ),
        ReelData(
          videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-mother-with-her-little-daughter-eating-a-marshmallow-in-nature-39764-large.mp4',
          username: '@family_time',
          userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          caption: 'Sweet moments in nature! 🏕️🍡',
          likes: 3456,
          comments: 512,
          isFollowing: true,
        ),
        ReelData(
          videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-taking-photos-from-different-angles-of-a-model-34421-large.mp4',
          username: '@photo_pro',
          userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          caption: 'Behind the scenes of today\'s photoshoot 📸',
          likes: 98765,
          comments: 1234,
          isFollowing: false,
        ),
        ReelData(
          videoPath: 'https://assets.mixkit.co/videos/preview/mixkit-girl-in-neon-sign-1232-large.mp4',
          username: '@city_vibes',
          userAvatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          caption: 'Neon lights and city nights 🌃✨',
          likes: 45678,
          comments: 890,
          isFollowing: true,
        ),
      ]);
    });
  }

  List<ReelData> get combinedReels {
    final userVideoPosts = feedController.posts.where((p) {
      if (p.mediaUrls.isEmpty) return false;
      final path = p.mediaUrls.first.toLowerCase();
      return path.endsWith('.mp4') || path.endsWith('.mov') || path.endsWith('.avi');
    }).map((p) => ReelData(
      videoPath: p.mediaUrls.first,
      username: p.authorName ?? '@current_user',
      userAvatar: p.authorAvatar ?? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      caption: p.content,
      likes: p.likesCount,
      comments: p.commentsCount,
      isFollowing: false,
    )).toList();
    
    return [...userVideoPosts, ...mockReels];
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(brightness: Brightness.dark),
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            Obx(() {
              final currentReels = combinedReels;
              return PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemCount: currentReels.length + 1, // +1 for loading indicator
              onPageChanged: (index) {
                // Load more reels when the user reaches the end
                if (index == currentReels.length - 1) {
                  _loadMoreReels();
                }
              },
              itemBuilder: (context, index) {
                if (index == currentReels.length) {
                  // Show a loading indicator at the end
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }
                return InstagramReelItem(reel: currentReels[index]);
              },
            );
            }),
            if (widget.showBackButton)
              Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                left: 16,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
          ],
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
    bool isAbsolute = widget.reel.videoPath.startsWith('/') || widget.reel.videoPath.contains(':\\');
    
    if (isNetwork) {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoPath));
    } else if (isAbsolute) {
      _videoController = VideoPlayerController.file(File(widget.reel.videoPath));
    } else {
      _videoController = VideoPlayerController.asset(widget.reel.videoPath);
    }
        
    _videoController.initialize().then((_) {
      _videoController.setLooping(true);
      _videoController.play();
      if (mounted) {
        setState(() {});
      }
    }).catchError((error) {
      debugPrint("Video initialize error: $error");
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
            const SizedBox(width: 8),
            FollowButton(
              userId: reel.username,
              initialIsFollowing: reel.isFollowing,
              customFollowWidget: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Follow',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
              customFollowingWidget: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Following',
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

  Widget _buildAction(IconData icon, String text, {Color iconColor = Colors.white, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                width: 48,
                height: 48,
                color: Colors.black.withOpacity(0.2),
                child: Icon(icon, color: iconColor, size: 24),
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(() {
          final isLiked = FeedController.instance.isLiked(reel.videoPath);
          return _buildAction(
            isLiked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
            _formatCount(reel.likes + (isLiked ? 1 : 0)),
            iconColor: isLiked ? Colors.red : Colors.white,
            onTap: () => FeedController.instance.toggleLike(reel.videoPath),
          );
        }),
        const SizedBox(height: 20),
        _buildAction(
          CupertinoIcons.chat_bubble, 
          _formatCount(reel.comments),
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => CommentBottomSheet(initialCommentCount: reel.comments),
            );
          },
        ),
        const SizedBox(height: 20),
        _buildAction(
          CupertinoIcons.paperplane, 
          'Share',
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (context) => ShareBottomSheet(videoUrl: reel.videoPath),
            );
          },
        ),
        const SizedBox(height: 20),
        Obx(() {
          final isSaved = FeedController.instance.isSaved(reel.videoPath);
          return _buildAction(
            isSaved ? CupertinoIcons.bookmark_fill : CupertinoIcons.bookmark,
            'Save',
            iconColor: isSaved ? Colors.yellow : Colors.white,
            onTap: () => FeedController.instance.toggleSave(reel.videoPath),
          );
        }),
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
