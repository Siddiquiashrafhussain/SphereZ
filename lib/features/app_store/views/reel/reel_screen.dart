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
      videoPath: 'assets/videos/AQMh3K6HOyLL4QfmHLxrJ4rSXLg2896NLKu0UEZk7EMvmeejlUa_DhJIyV4gyeocNG0zjJIvALAABEpBdfF1iHyd9wCtdsuR8ofm3Xs.mp4',
      username: 'Sony SAB',
      userAvatar: 'assets/avatar1.jpg',
      caption: 'Tina’s First Day With The Gada Family #Comedy',
      likes: 1245,
      comments: 256,
      isFollowing: false,
    ),
    ReelData(
      videoPath: 'assets/videos/SaveVid.Net_AQPH4vh-Hvi2DUL-7NBXF4Dg_2UmaF9QUF_CeZK6uEJpod6NwS-dFQjN2xr4mqMqUYWgZb0BYS1IqSHgX7XcgU9Q7vpEG-NxwDnnbNY.mp4',
      username: 'user2',
      userAvatar: 'assets/avatar2.jpg',
      caption: 'Check out my dance moves! 💃',
      likes: 3456,
      comments: 512,
      isFollowing: true,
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
          videoPath: 'assets/videos/AQMh3K6HOyLL4QfmHLxrJ4rSXLg2896NLKu0UEZk7EMvmeejlUa_DhJIyV4gyeocNG0zjJIvALAABEpBdfF1iHyd9wCtdsuR8ofm3Xs.mp4',
          username: 'Sony SAB',
          userAvatar: 'assets/avatar1.jpg',
          caption: 'Tina’s First Day With The Gada Family #Comedy',
          likes: 1245,
          comments: 256,
          isFollowing: false,
        ),
        ReelData(
          videoPath: 'assets/videos/SaveVid.Net_AQPH4vh-Hvi2DUL-7NBXF4Dg_2UmaF9QUF_CeZK6uEJpod6NwS-dFQjN2xr4mqMqUYWgZb0BYS1IqSHgX7XcgU9Q7vpEG-NxwDnnbNY.mp4',
          username: 'user2',
          userAvatar: 'assets/avatar2.jpg',
          caption: 'Check out my dance moves! 💃',
          likes: 3456,
          comments: 512,
          isFollowing: true,
        ),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Reels', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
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
            return Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
          return InstagramReelItem(reel: reels[index]);
        },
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
    _videoController = VideoPlayerController.asset(widget.reel.videoPath)
      ..initialize().then((_) {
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
              : Center(child: CircularProgressIndicator()),
          if (!_isPlaying)
            Center(
              child: Icon(Icons.play_circle_outline,
                  color: Colors.white.withOpacity(0.7), size: 80),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomSection(reel: widget.reel),
          ),
          Positioned(
            right: 10,
            bottom: 100,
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
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(reel.userAvatar),
                radius: 15,
              ),
              SizedBox(width: 10),
              Text(
                reel.username,
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 10),
              if (!reel.isFollowing)
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  ),
                  child: Text('Follow'),
                ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            reel.caption,
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _SideActions extends StatelessWidget {
  final ReelData reel;

  const _SideActions({Key? key, required this.reel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ActionButton(icon: Icons.favorite, count: reel.likes, color: Colors.red,),
        _ActionButton(icon: Icons.comment, count: reel.comments, color: Colors.white),
        IconButton(
          icon: Icon(Icons.share, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final int count;
  final Color color;

  const _ActionButton({
    Key? key,
    required this.icon,
    required this.count,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: color),
          onPressed: () {},
        ),
        Text(
          _formatCount(count),
          style: TextStyle(color: Colors.white),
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