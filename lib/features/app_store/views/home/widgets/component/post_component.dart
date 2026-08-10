import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/posts/media_detail_screen.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/common/widgets/follow_button.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class PostComponent extends StatelessWidget {
  final String id;
  final String profilePic;
  final String name;
  final String username;
  final String time;
  final String content;
  final String? mediaUrl;
  final String views;
  final String likes;
  final String comments;
  final String shares;
  final bool showFollowButton;
  final bool isLocalMedia;
  final bool isVideo;

  const PostComponent({
    super.key,
    this.id = 'default_post',
    this.profilePic =
        'https://api.dicebear.com/7.x/avataaars/png?seed=TechEnthusiast',
    this.name = 'Tech Enthusiast',
    this.username = '@tech_guru',
    this.time = '2h',
    this.content =
        'Exploring the latest in AI and robotics. The future is closer than we think! Just saw some incredible advancements in neural networks today. 🤖✨ #AI #TechTrends #Future',
    this.mediaUrl = 'https://picsum.photos/seed/post1/600/337',
    this.views = '12.5K',
    this.likes = '1.2K',
    this.comments = '85',
    this.shares = '42',
    this.showFollowButton = true,
    this.isLocalMedia = false,
    this.isVideo = false,
  });

  bool get _isVideo {
    if (isVideo) return true;
    if (mediaUrl == null) return false;
    final lowerCaseUrl = mediaUrl!.toLowerCase();
    return lowerCaseUrl.endsWith('.mp4') ||
        lowerCaseUrl.endsWith('.mov') ||
        lowerCaseUrl.endsWith('.mkv') ||
        lowerCaseUrl.endsWith('.webm') ||
        lowerCaseUrl.endsWith('.avi') ||
        (isLocalMedia && lowerCaseUrl.contains('video'));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor =
        isDark ? Colors.grey[400]! : const Color(0xFF64748B);
    final contentTextColor =
        isDark ? Colors.grey[300]! : const Color(0xFF334155);
    final borderColor = isDark ? Colors.white24 : const Color(0xFFF1F5F9);
    final imageBgColor = isDark ? Colors.grey[900]! : const Color(0xFFF1F5F9);
    final imageBorderColor = isDark ? Colors.white24 : const Color(0xFFE2E8F0);
    final buttonBgColor = isDark ? Colors.white : Colors.black;
    final buttonTextColor = isDark ? Colors.black : Colors.white;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(bottom: BorderSide(color: borderColor, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => Get.to(() => const UserProfileScreen()),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: imageBorderColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Image.network(profilePic, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            height: 20 / 14,
                          ),
                        ),
                        Text(
                          '$username • $time',
                          style: TextStyle(
                            color: secondaryTextColor,
                            fontSize: 12,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            height: 16 / 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (showFollowButton)
                FollowButton(
                  userId: username,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  borderRadius: 9999.0,
                  customFollowWidget: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: buttonBgColor,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      'Follow',
                      style: TextStyle(
                        color: buttonTextColor,
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        height: 16 / 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // Content Text
          InkWell(
            onTap: () {},
            child: Text(
              content,
              style: TextStyle(
                color: contentTextColor,
                fontSize: 16,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                height: 26 / 16,
              ),
            ),
          ),
          if (mediaUrl != null && mediaUrl!.isNotEmpty) ...[
            const SizedBox(height: 12),
            // Image
            InkWell(
              onTap: () {
                Get.to(
                  () => MediaDetailScreen(
                    mediaUrl: mediaUrl!,
                    isLocalMedia: isLocalMedia,
                    isVideo: _isVideo,
                  ),
                );
              },
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: imageBgColor,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: imageBorderColor, width: 1),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child:
                      _isVideo
                          ? Container(
                            color: Colors.black,
                            child: const Center(
                              child: Icon(
                                Icons.play_circle_fill,
                                color: Colors.white70,
                                size: 48,
                              ),
                            ),
                          )
                          : (isLocalMedia
                              ? (kIsWeb
                                  ? Image.network(mediaUrl!, fit: BoxFit.cover)
                                  : Image.file(
                                    File(mediaUrl!),
                                    fit: BoxFit.cover,
                                  ))
                              : Image.network(mediaUrl!, fit: BoxFit.cover)),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          // Bottom Actions
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: borderColor, width: 1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionItem(
                  Icons.visibility_outlined,
                  views,
                  secondaryTextColor,
                ),
                Obx(() {
                  final isLiked = FeedController.instance.isLiked(id);
                  
                  String displayLikes = likes;
                  if (isLiked) {
                    final cleanStr = likes.replaceAll(',', '');
                    final intValue = int.tryParse(cleanStr);
                    if (intValue != null) {
                      final newCount = intValue + 1;
                      if (newCount >= 1000) {
                        displayLikes = newCount.toString().replaceAllMapped(
                            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                            (Match m) => '${m[1]},');
                      } else {
                        displayLikes = newCount.toString();
                      }
                    }
                  }

                  return _buildActionItem(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    displayLikes,
                    isLiked ? Colors.red : secondaryTextColor,
                    onTap: () => FeedController.instance.toggleLike(id),
                  );
                }),
                _buildActionItem(
                  Icons.chat_bubble_outline,
                  comments,
                  secondaryTextColor,
                  onTap: () => _showCommentsBottomSheet(context),
                ),
                _buildActionItem(
                  Icons.repeat,
                  shares,
                  secondaryTextColor,
                  onTap: () => _showRepostOptions(context),
                ),
                InkWell(
                  onTap: () async {
                    final shareContent =
                        'Check out this post from $name: $content';
                    try {
                      await Share.share(shareContent);
                    } catch (e) {
                      await Clipboard.setData(
                        ClipboardData(text: shareContent),
                      );
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Link copied to clipboard!'),
                          ),
                        );
                      }
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 4.0,
                    ),
                    child: Icon(
                      Icons.share_outlined,
                      color: secondaryTextColor,
                      size: 18,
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

  Widget _buildActionItem(
    IconData icon,
    String text,
    Color color, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                height: 16 / 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCommentsBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor =
        isDark
            ? const Color(0xFF15202B)
            : Colors.white; // Twitter dark mode color
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.grey[400] : Colors.grey[600];
    final buttonBgColor = isDark ? Colors.white : Colors.black;
    final buttonTextColor = isDark ? Colors.black : Colors.white;
    final imageBorderColor = isDark ? Colors.white24 : const Color(0xFFE2E8F0);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Drag Handle & Title
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Replies',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(color: Colors.grey.withOpacity(0.2), height: 1),

              // Comments List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: 5,
                  separatorBuilder:
                      (context, index) =>
                          Divider(color: Colors.grey.withOpacity(0.2)),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color:
                                  isDark
                                      ? Colors.white24
                                      : const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Image.network(
                              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150${index + 20}',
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
                                    Text(
                                      'User ${index + 1}',
                                      style: TextStyle(
                                        color: textColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '@user${index + 1} • 2h',
                                      style: TextStyle(
                                        color: secondaryTextColor,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'This is an amazing post! I totally agree with what you said here.',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.chat_bubble_outline,
                                      size: 14,
                                      color: secondaryTextColor,
                                    ),
                                    const SizedBox(width: 16),
                                    Icon(
                                      Icons.repeat,
                                      size: 14,
                                      color: secondaryTextColor,
                                    ),
                                    const SizedBox(width: 16),
                                    Icon(
                                      Icons.favorite_border,
                                      size: 14,
                                      color: secondaryTextColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Reply Input Field
              Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                  left: 16,
                  right: 16,
                  top: 12,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  border: Border(
                    top: BorderSide(color: Colors.grey.withOpacity(0.2)),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color:
                            isDark ? Colors.white24 : const Color(0xFFE2E8F0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Image.network(
                        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isDark
                                  ? Colors.grey[900]
                                  : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: imageBorderColor),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Post your reply...',
                            hintStyle: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 14,
                              fontFamily: 'Inter',
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: TextStyle(
                            color: textColor,
                            fontSize: 14,
                            fontFamily: 'Inter',
                          ),
                          maxLines: null,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: buttonBgColor,
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          'Reply',
                          style: TextStyle(
                            color: buttonTextColor,
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showRepostOptions(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF15202B) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.only(bottom: 32, top: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.repeat, size: 28, color: Colors.green),
                      const SizedBox(width: 16),
                      Text(
                        'Repost',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.edit_outlined, size: 28),
                      const SizedBox(width: 16),
                      Text(
                        'Quote',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
