import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:sphere/common/widgets/follow_button.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';

// Chat Message Model
class LiveChatMessage {
  final String username;
  final String message;
  final String? avatarUrl;
  final Color? color;

  LiveChatMessage({required this.username, required this.message, this.avatarUrl, this.color});
}

class LiveDetailsScreen extends StatefulWidget {
  final String videoId;

  const LiveDetailsScreen({super.key, this.videoId = 'live_stream_1'});

  @override
  State<LiveDetailsScreen> createState() => _LiveDetailsScreenState();
}

class _LiveDetailsScreenState extends State<LiveDetailsScreen> {
  late VideoPlayerController _videoController;
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  bool _isPlaying = true;
  bool _showControls = false;

  final List<LiveChatMessage> _chatMessages = [
    LiveChatMessage(username: 'Hussain@123', message: 'hi hellow', avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=123'),
    LiveChatMessage(username: 'TechFan', message: 'Excited for this tutorial!', avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=200'),
    LiveChatMessage(username: 'DevMaster', message: 'Tailwind is the best!', avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=300'),
  ];

  @override
  void initState() {
    super.initState();
    // Using a sample video URL from mixkit
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse('https://assets.mixkit.co/videos/preview/mixkit-tree-with-yellow-flowers-1173-large.mp4'),
    )..initialize().then((_) {
        setState(() {});
        _videoController.setLooping(true);
        _videoController.play();
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chatController.dispose();
    _scrollController.dispose();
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

  void _sendMessage() {
    if (_chatController.text.trim().isEmpty) return;
    
    setState(() {
      _chatMessages.add(LiveChatMessage(
        username: 'You',
        message: _chatController.text.trim(),
        avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=You',
      ));
    });
    
    _chatController.clear();
    
    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3435);
    final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF596061);
    final dividerColor = isDark ? Colors.grey[800]! : const Color(0xFFEBEEEF);

    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          // Simulated Video Player Header
          _buildVideoPlayerHeader(context),
          
          // Metadata and Chat
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    color: surfaceColor,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          'How to Build a Modern Website with Next.js and Tailwind CSS',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 18,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 12),
                        
                        // Viewers and Time
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                                  const SizedBox(width: 6),
                                  const Text(
                                    '15K Watching',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Started 1 hour ago',
                              style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 13,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        
                        // Actions Row (Reactive)
                        _buildActionsRow(isDark),
                        const SizedBox(height: 24),
                        Divider(height: 1, thickness: 1, color: dividerColor),
                        const SizedBox(height: 20),
                        
                        // Creator Row (Reactive Follow)
                        _buildCreatorRow(isDark, textColor, secondaryTextColor),
                      ],
                    ),
                  ),
                ),
                
                // Live Chat Section
                SliverFillRemaining(
                  hasScrollBody: true, // Let it scroll within the remaining space
                  child: Container(
                    color: bgColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Chat Header
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(color: dividerColor)),
                            color: surfaceColor,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(CupertinoIcons.chat_bubble_2_fill, color: textColor, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Live Chat',
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(Icons.more_vert, color: secondaryTextColor, size: 20),
                            ],
                          ),
                        ),
                        
                        // Chat Messages List
                        Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.all(16),
                            itemCount: _chatMessages.length,
                            itemBuilder: (context, index) {
                              final msg = _chatMessages[index];
                              return _buildChatMessage(
                                msg.username, 
                                msg.message, 
                                isDark, 
                                secondaryTextColor, 
                                textColor, 
                                avatarUrl: msg.avatarUrl
                              );
                            },
                          ),
                        ),
                        
                        // Chat Input Area
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: surfaceColor,
                            border: Border(top: BorderSide(color: dividerColor)),
                          ),
                          child: SafeArea(
                            top: false,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF2D3748) : const Color(0xFFF2F4F4),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                children: [
                                  Icon(CupertinoIcons.smiley, color: secondaryTextColor, size: 24),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextField(
                                      controller: _chatController,
                                      style: TextStyle(color: textColor, fontFamily: 'Inter', fontSize: 14),
                                      decoration: InputDecoration(
                                        hintText: 'Chat publicly...',
                                        hintStyle: TextStyle(
                                          color: isDark ? Colors.grey[500] : const Color(0xFF6B7280),
                                          fontFamily: 'Inter',
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                      onSubmitted: (_) => _sendMessage(),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(CupertinoIcons.paperplane_fill, color: Color(0xFF0095F6)),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: _sendMessage,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayerHeader(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showControls = !_showControls;
        });
      },
      child: Container(
        width: double.infinity,
        height: 280, 
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Video Player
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
              
            // Controls Overlay
            if (_showControls || !_isPlaying) ...[
              Container(color: Colors.black.withOpacity(0.4)),
              Center(
                child: GestureDetector(
                  onTap: _togglePlay,
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        _isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              ),
            ],
            
            // Back Button
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white, shadows: [Shadow(color: Colors.black45, blurRadius: 4)]),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            
            // Top Right Icons
            Positioned(
              top: MediaQuery.of(context).padding.top + 20,
              right: 16,
              child: Row(
                children: [
                  const Icon(CupertinoIcons.tv, color: Colors.white, shadows: [Shadow(color: Colors.black45, blurRadius: 4)]),
                  const SizedBox(width: 16),
                  const Icon(Icons.settings, color: Colors.white, shadows: [Shadow(color: Colors.black45, blurRadius: 4)]),
                ],
              ),
            ),
            
            // LIVE Indicator and Duration
            Positioned(
              bottom: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'LIVE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionsRow(bool isDark) {
    final actionBgColor = isDark ? const Color(0xFF2D3748) : const Color(0xFFF2F4F4);
    final actionTextColor = isDark ? Colors.white : const Color(0xFF2D3435);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Like button (Reactive)
          Obx(() {
            final isLiked = FeedController.instance.isLiked(widget.videoId);
            return Container(
              decoration: BoxDecoration(
                color: actionBgColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => FeedController.instance.toggleLike(widget.videoId),
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Row(
                        children: [
                          Icon(
                            isLiked ? CupertinoIcons.hand_thumbsup_fill : CupertinoIcons.hand_thumbsup, 
                            color: isLiked ? Colors.blue : actionTextColor, 
                            size: 18
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isLiked ? '1.2K' : '1.1K', 
                            style: TextStyle(
                              color: isLiked ? Colors.blue : actionTextColor, 
                              fontSize: 14, 
                              fontWeight: FontWeight.w600
                            )
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(width: 1, height: 24, color: Colors.grey.withOpacity(0.3)),
                  InkWell(
                    onTap: () {}, // Not implemented
                    borderRadius: const BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Icon(CupertinoIcons.hand_thumbsdown, color: actionTextColor, size: 18),
                    ),
                  ),
                ],
              ),
            );
          }),
          
          const SizedBox(width: 12),
          // Share
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(color: actionBgColor, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Icon(CupertinoIcons.arrow_turn_up_right, color: actionTextColor, size: 18),
                const SizedBox(width: 8),
                Text('Share', style: TextStyle(color: actionTextColor, fontSize: 14, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          
          const SizedBox(width: 12),
          // Save (Reactive)
          Obx(() {
            final isSaved = FeedController.instance.isSaved(widget.videoId);
            return InkWell(
              onTap: () => FeedController.instance.toggleSave(widget.videoId),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(color: actionBgColor, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Icon(
                      isSaved ? CupertinoIcons.bookmark_fill : CupertinoIcons.bookmark, 
                      color: isSaved ? Colors.amber : actionTextColor, 
                      size: 18
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Save', 
                      style: TextStyle(
                        color: isSaved ? Colors.amber : actionTextColor, 
                        fontSize: 14, 
                        fontWeight: FontWeight.w600
                      )
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCreatorRow(bool isDark, Color textColor, Color secondaryTextColor) {
    return InkWell(
      onTap: () => Get.to(() => const UserProfileScreen()),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22), // Fully round
                    image: const DecorationImage(
                      image: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=TechInsights'),
                      fit: BoxFit.cover,
                    ),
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
                              style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w700),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.check_circle, color: Color(0xFF0095F6), size: 14),
                        ],
                      ),
                      Text('1.3M followers', style: TextStyle(color: secondaryTextColor, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Reactive Follow Button
          FollowButton(
            userId: 'TechInsights', // Fixed user ID for this mock live
            borderRadius: 20.0,
            customFollowWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? Colors.white : Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Follow', 
                style: TextStyle(
                  color: isDark ? Colors.black : Colors.white, 
                  fontSize: 14, 
                  fontWeight: FontWeight.w700
                )
              ),
            ),
            customFollowingWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[800] : Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_active, color: textColor, size: 16),
                  const SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down, color: textColor, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatMessage(
    String name,
    String message,
    bool isDark,
    Color secondaryTextColor,
    Color textColor,
    {String? avatarUrl}
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFD3DBDD),
              shape: BoxShape.circle,
              image: avatarUrl != null ? DecorationImage(image: NetworkImage(avatarUrl), fit: BoxFit.cover) : null,
            ),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name, 
                      style: TextStyle(
                        color: name == 'You' ? const Color(0xFF0095F6) : secondaryTextColor, 
                        fontSize: 13, 
                        fontWeight: FontWeight.w600
                      )
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  message, 
                  style: TextStyle(
                    color: textColor, 
                    fontSize: 14, 
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  )
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
