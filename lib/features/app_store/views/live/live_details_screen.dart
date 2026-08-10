import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/profile_screen.dart';

class LiveDetailsScreen extends StatefulWidget {
  final String videoId;

  const LiveDetailsScreen({super.key, required this.videoId});

  @override
  State<LiveDetailsScreen> createState() => _LiveDetailsScreenState();
}

class _LiveDetailsScreenState extends State<LiveDetailsScreen> {
  bool _isFollowing = false;
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _messages = [
    {'user': 'Alex', 'message': 'Let\'s goooo! 🔥', 'color': Colors.blue},
    {'user': 'Sam99', 'message': 'What an amazing play', 'color': Colors.green},
    {'user': 'Jordan', 'message': 'Can\'t believe they pulled that off', 'color': Colors.purple},
    {'user': 'Taylor', 'message': 'Hype hype hype!', 'color': Colors.orange},
    {'user': 'ChrisGamer', 'message': 'GG', 'color': Colors.red},
  ];

  void _sendMessage() {
    if (_chatController.text.trim().isEmpty) return;
    
    setState(() {
      _messages.add({
        'user': 'You',
        'message': _chatController.text.trim(),
        'color': Colors.amber,
      });
      _chatController.clear();
    });
    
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
  void dispose() {
    _chatController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F0F13) : const Color(0xFFF9F9F9);
    final surfaceColor = isDark ? const Color(0xFF1A1B20) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            if (isKeyboardOpen)
              SizedBox(
                height: 100,
                width: double.infinity,
                child: _buildVideoPlayer(),
              )
            else
              AspectRatio(
                aspectRatio: 16 / 9,
                child: _buildVideoPlayer(),
              ),


            // Details and Chat Section
            Expanded(
              child: Column(
                children: [
                  // Channel Info
                  if (!isKeyboardOpen)
                    Container(
                      padding: const EdgeInsets.all(16),
                    color: surfaceColor,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => Get.to(() => const ProfileScreen()),
                          child: const CircleAvatar(
                            radius: 24,
                            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'World Finals: The Ultimate Showdown',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Global Gaming League',
                                style: TextStyle(
                                  color: textColor.withOpacity(0.7),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _isFollowing = !_isFollowing;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isFollowing 
                                ? (isDark ? Colors.white12 : Colors.black12)
                                : (isDark ? Colors.white : Colors.black),
                            foregroundColor: _isFollowing
                                ? (isDark ? Colors.white : Colors.black)
                                : (isDark ? Colors.black : Colors.white),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            elevation: 0,
                          ),
                          child: Text(_isFollowing ? 'Following' : 'Follow', style: const TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),

                  // Divider
                  if (!isKeyboardOpen)
                    Divider(height: 1, color: isDark ? Colors.white12 : Colors.black12),

                  // Live Chat Area
                  Expanded(
                    child: Container(
                      color: bgColor,
                      child: Column(
                        children: [
                          if (!isKeyboardOpen)
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                children: [
                                  Text('Live Chat', style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                                  const Spacer(),
                                  Icon(CupertinoIcons.slider_horizontal_3, color: textColor, size: 20),
                                ],
                              ),
                            ),
                          Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              itemCount: _messages.length,
                              itemBuilder: (context, index) {
                                final msg = _messages[index];
                                return _buildChatMessage(
                                  msg['user'],
                                  msg['message'],
                                  msg['color'],
                                  isDark,
                                );
                              },
                            ),
                          ),
                          // Chat input
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            color: surfaceColor,
                            child: SafeArea(
                              top: false,
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 16,
                                    backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: TextField(
                                        controller: _chatController,
                                        style: TextStyle(color: textColor, fontSize: 14),
                                        onSubmitted: (_) => _sendMessage(),
                                        decoration: InputDecoration(
                                          hintText: 'Chat publicly...',
                                          hintStyle: TextStyle(color: textColor.withOpacity(0.5), fontSize: 14),
                                          border: InputBorder.none,
                                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: Icon(CupertinoIcons.paperplane_fill, color: isDark ? Colors.white70 : Colors.black54),
                                    onPressed: _sendMessage,
                                  ),
                                ],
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
      ),
    );
  }

  Widget _buildChatMessage(String user, String message, Color userColor, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            user,
            style: TextStyle(
              color: userColor,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return Container(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200',
            fit: BoxFit.cover,
          ),
          Container(color: Colors.black.withOpacity(0.3)),
          // Top controls
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(CupertinoIcons.arrow_left, color: Colors.white, size: 24),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE50914),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Row(
                    children: [
                      Icon(CupertinoIcons.eye_solid, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text('12.5K', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Play icon in center
          const Center(
            child: Icon(
              CupertinoIcons.play_circle_fill,
              color: Colors.white70,
              size: 64,
            ),
          ),
        ],
      ),
    );
  }
}
