import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:sphere/features/app_store/views/videos/widgets/up_next_video_card.dart';
import 'package:sphere/common/widgets/follow_button.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/common/widgets/video_options_bottom_sheet.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class VideoDetailsScreen extends StatefulWidget {
  final String videoId;
  const VideoDetailsScreen({super.key, this.videoId = 'video_tutorial_1'});

  @override
  State<VideoDetailsScreen> createState() => _VideoDetailsScreenState();
}

class _VideoDetailsScreenState extends State<VideoDetailsScreen> {
  bool isAutoplayEnabled = true;
  late VideoPlayerController _videoController;
  bool _isPlaying = true;
  bool _showControls = false;
  bool _isDescriptionExpanded = false;

  @override
  void initState() {
    super.initState();
    // High-quality mock video URL
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse('https://assets.mixkit.co/videos/preview/mixkit-software-developer-working-on-code-4171-large.mp4'),
    )..initialize().then((_) {
        setState(() {});
        _videoController.setLooping(true);
        _videoController.play();
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      if (_videoController.value.isPlaying) {
        _videoController.pause();
        _isPlaying = false;
        _showControls = true;
      } else {
        _videoController.play();
        _isPlaying = true;
        _showControls = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final surfaceColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3435);
    final Color secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF596061);
    final pillBgColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF2F4F4);

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          // Combined Header and Video Player (Pinned)
          SliverPersistentHeader(
            pinned: true,
            delegate: _VideoDetailsHeaderDelegate(
              topPadding: MediaQuery.of(context).padding.top,
              surfaceColor: surfaceColor,
              textColor: textColor,
              onBack: () => Navigator.pop(context),
              video: _buildVideoPlayer(),
            ),
          ),
          
          // Main Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Stats
                  Text(
                    'How to Build a Modern Website with Next.js and Tailwind CSS',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.375, // 27.50 / 20
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '1.2M VIEWS',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 11,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.55,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '•',
                          style: TextStyle(
                            color: secondaryTextColor.withOpacity(0.50),
                            fontSize: 11,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.55,
                          ),
                        ),
                      ),
                      Text(
                        '2 WEEKS AGO',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 11,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.55,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Action Row (Reactive)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    child: Row(
                      children: [
                        // Like/Dislike Pill
                        Obx(() {
                          final isLiked = FeedController.instance.isLiked(widget.videoId);
                          final isDisliked = FeedController.instance.isDisliked(widget.videoId);
                          return Container(
                            height: 32,
                            decoration: BoxDecoration(
                              color: pillBgColor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () => FeedController.instance.toggleLike(widget.videoId),
                                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Row(
                                      children: [
                                        Icon(
                                          isLiked ? CupertinoIcons.hand_thumbsup_fill : CupertinoIcons.hand_thumbsup, 
                                          size: 16, 
                                          color: isLiked ? Colors.blue : textColor
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          isLiked ? '124K' : '123K',
                                          style: TextStyle(
                                            color: isLiked ? Colors.blue : textColor,
                                            fontSize: 12,
                                            fontFamily: 'Inter',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(width: 1, height: 16, color: isDark ? Colors.grey[700] : Colors.grey[300]),
                                InkWell(
                                  onTap: () => FeedController.instance.toggleDislike(widget.videoId),
                                  borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Icon(
                                      isDisliked ? CupertinoIcons.hand_thumbsdown_fill : CupertinoIcons.hand_thumbsdown, 
                                      size: 16, 
                                      color: isDisliked ? Colors.red : textColor
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(width: 8),
                        // Share Pill
                        _buildActionPill(CupertinoIcons.arrow_turn_up_right, 'Share', pillBgColor, textColor, onTap: () async {
                          const shareContent = 'Check out this awesome video on Spherez!';
                          try {
                            await Share.share(shareContent);
                          } catch (e) {
                            await Clipboard.setData(const ClipboardData(text: shareContent));
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Link copied to clipboard!')),
                              );
                            }
                          }
                        }),
                        const SizedBox(width: 8),
                        // Save Pill
                        Obx(() {
                          final isSaved = FeedController.instance.isSaved(widget.videoId);
                          return _buildActionPill(
                            isSaved ? CupertinoIcons.bookmark_fill : CupertinoIcons.bookmark, 
                            'Save', 
                            pillBgColor, 
                            isSaved ? Colors.amber : textColor,
                            onTap: () => FeedController.instance.toggleSave(widget.videoId),
                          );
                        }),
                        const SizedBox(width: 8),
                        // More Pill
                        InkWell(
                          onTap: () => showVideoOptionsBottomSheet(context),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            height: 32,
                            width: 32,
                            decoration: BoxDecoration(
                              color: pillBgColor,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.more_horiz, size: 16, color: textColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Creator Row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      color: pillBgColor.withOpacity(isDark ? 1.0 : 0.30),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => Get.to(() => const UserProfileScreen()),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: surfaceColor, width: 2),
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  child: Image.network(
                                    'https://api.dicebear.com/7.x/micah/png?seed=TechInsights',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              'Tech Insights',
                                              style: TextStyle(
                                                color: textColor,
                                                fontSize: 14,
                                                fontFamily: 'Inter',
                                                fontWeight: FontWeight.w700,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          const Icon(Icons.verified, size: 12, color: Color(0xFF5E5E5E)),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '1.3M followers',
                                        style: TextStyle(
                                          color: secondaryTextColor,
                                          fontSize: 11,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Row(
                          children: [
                            FollowButton(
                              userId: 'TechInsights',
                              borderRadius: 16.0,
                              customFollowWidget: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white : const Color(0xFF2D3435),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  'Follow',
                                  style: TextStyle(
                                    color: isDark ? Colors.black : const Color(0xFFF9F9F9),
                                    fontSize: 12,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              customFollowingWidget: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.grey[800] : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  'Following',
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontSize: 12,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(CupertinoIcons.bell, size: 20, color: secondaryTextColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTag('#Next.js', isDark),
                      _buildTag('#Tailwind CSS', isDark),
                      _buildTag('#Web Development', isDark),
                      _buildTag('#React', isDark),
                      _buildTag('#Tutorial', isDark),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Description
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isDescriptionExpanded = !_isDescriptionExpanded;
                      });
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'In this comprehensive tutorial, we dive deep into building a modern, responsive website using the power of Next.js 14 and Tailwind CSS. Learn how to leverage server components, optimized images, and utility-first styling for a professional-grade production site.',
                          style: TextStyle(
                            color: secondaryTextColor,
                            fontSize: 13,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            height: 1.625, // 21.13 / 13
                          ),
                          maxLines: _isDescriptionExpanded ? null : 2,
                          overflow: _isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                        ),
                        if (!_isDescriptionExpanded)
                          Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              'Read more',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 13,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Comments Section Preview
                  InkWell(
                    onTap: () => _showCommentsBottomSheet(context, isDark, textColor, secondaryTextColor),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: pillBgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Comments',
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '3',
                                    style: TextStyle(
                                      color: secondaryTextColor,
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(CupertinoIcons.chevron_up_chevron_down, size: 14, color: textColor),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xFFE4E9EA),
                                  image: const DecorationImage(
                                    image: NetworkImage('https://api.dicebear.com/7.x/micah/png?seed=Marcus'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'This is exactly what I needed for my portfolio project!',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 12,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  
                  // Up Next Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'UP NEXT',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'Autoplay',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 10,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          CupertinoSwitch(
                            value: isAutoplayEnabled,
                            activeColor: isDark ? Colors.white : const Color(0xFF5E5E5E),
                            onChanged: (value) {
                              setState(() {
                                isAutoplayEnabled = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Up Next List
                  InkWell(
                    onTap: () => Get.to(() => const VideoDetailsScreen(videoId: 'video_react_hooks')),
                    child: const UpNextVideoCard(
                      thumbnailUrl: 'https://images.unsplash.com/photo-1555949963-aa79dcee981c',
                      duration: '12:45',
                      title: 'Mastering React Hooks in 2024',
                      creatorName: 'Tech Insights',
                      views: '850K views',
                      profileUrl: 'https://api.dicebear.com/7.x/micah/png?seed=TechInsights',
                    ),
                  ),
                  const SizedBox(height: 24),
                  InkWell(
                    onTap: () => Get.to(() => const VideoDetailsScreen(videoId: 'video_css_grid')),
                    child: const UpNextVideoCard(
                      thumbnailUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
                      duration: '18:22',
                      title: 'Advanced CSS Layouts with Grid',
                      creatorName: 'Design Code',
                      views: '2.1M views',
                      profileUrl: 'https://api.dicebear.com/7.x/micah/png?seed=DesignCode',
                    ),
                  ),
                  const SizedBox(height: 64),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showControls = !_showControls;
        });
      },
      child: Container(
        height: 220,
        width: double.infinity,
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_videoController.value.isInitialized)
              FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              )
            else
              const Center(child: CircularProgressIndicator(color: Colors.white)),
              
            if (_showControls || !_isPlaying) ...[
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.black.withOpacity(0.0),
                    ],
                  ),
                ),
              ),
              Center(
                child: GestureDetector(
                  onTap: _togglePlay,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    width: _isPlaying ? 56 : 72,
                    height: _isPlaying ? 56 : 72,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: _isPlaying ? 32 : 40,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            
            // Progress Bar (Simple representation)
            if (_videoController.value.isInitialized)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: VideoProgressIndicator(
                  _videoController,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    playedColor: Colors.red,
                    bufferedColor: Colors.white.withOpacity(0.5),
                    backgroundColor: Colors.transparent,
                  ),
                  padding: const EdgeInsets.only(top: 8),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionPill(IconData icon, String label, Color bgColor, Color textColor, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 12,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE4E9EA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isDark ? Colors.grey[400] : const Color(0xFF596061),
          fontSize: 11,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildComment(String name, String date, String content, String likes, String avatarUrl, Color textColor, Color secondaryTextColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => Get.to(() => const UserProfileScreen()),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFFE4E9EA),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.network(
              avatarUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    date,
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                content,
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(CupertinoIcons.hand_thumbsup, size: 12, color: textColor),
                  const SizedBox(width: 4),
                  Text(
                    likes,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(CupertinoIcons.hand_thumbsdown, size: 12, color: textColor),
                  const SizedBox(width: 16),
                  Text(
                    'Reply',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showCommentsBottomSheet(BuildContext context, bool isDark, Color textColor, Color secondaryTextColor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[500],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Comments',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 18,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Icon(CupertinoIcons.xmark, size: 20, color: textColor),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      children: [
                        _buildComment(
                          'Marcus Chen',
                          '2 days ago',
                          'This is exactly what I needed for my portfolio project! The explanation of Tailwind\'s JIT mode was super helpful.',
                          '42',
                          'https://api.dicebear.com/7.x/micah/png?seed=Marcus',
                          textColor,
                          secondaryTextColor,
                        ),
                        const SizedBox(height: 24),
                        _buildComment(
                          'Sarah Smith',
                          '1 week ago',
                          'Could you do a follow-up on integrating this with a headless CMS like Contentful?',
                          '12',
                          'https://api.dicebear.com/7.x/micah/png?seed=Sarah',
                          textColor,
                          secondaryTextColor,
                        ),
                      ],
                    ),
                  ),
                  // Add comment input
                  Container(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 12,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 12,
                    ),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
                      border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.2))),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[300],
                            image: const DecorationImage(
                              image: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=CurrentUser'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF1E293B) : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.withOpacity(0.3)),
                            ),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Add a comment...',
                                hintStyle: TextStyle(color: secondaryTextColor, fontSize: 13),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              ),
                              style: TextStyle(color: textColor, fontSize: 13),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(CupertinoIcons.paperplane_fill, color: Colors.blue, size: 24),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _VideoDetailsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double topPadding;
  final Color surfaceColor;
  final Color textColor;
  final VoidCallback onBack;
  final Widget video;

  _VideoDetailsHeaderDelegate({
    required this.topPadding,
    required this.surfaceColor,
    required this.textColor,
    required this.onBack,
    required this.video,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double headerHeight = topPadding > 0 ? topPadding + 56 : 80;
    
    return ClipRect(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  height: headerHeight,
                  padding: EdgeInsets.only(
                    top: topPadding > 0 ? topPadding : 24,
                    left: 24,
                    right: 24,
                    bottom: 8,
                  ),
                  decoration: BoxDecoration(
                    color: surfaceColor.withOpacity(0.80),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: onBack,
                        child: Icon(Icons.arrow_back, color: textColor),
                      ),
                      Row(
                        children: [
                          Icon(CupertinoIcons.search, size: 20, color: textColor),
                          const SizedBox(width: 16),
                          Icon(CupertinoIcons.bell, size: 20, color: textColor),
                          const SizedBox(width: 16),
                          Icon(CupertinoIcons.chat_bubble_text, size: 20, color: textColor),
                        ],
                      )
                    ],
                  ),
                ),
                // Video
                video,
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => (topPadding > 0 ? topPadding + 56 : 80) + 220.0;

  @override
  double get minExtent => 220.0;

  @override
  bool shouldRebuild(covariant _VideoDetailsHeaderDelegate oldDelegate) {
    return true; // We want it to rebuild when video state changes
  }
}
