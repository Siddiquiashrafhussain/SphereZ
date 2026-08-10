import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/features/app_store/views/posts/media_detail_screen.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class ImagePostComponent extends StatelessWidget {
  final String id;
  final bool isVideo;
  final String profilePic;
  final String name;
  final String username;
  final String time;
  final String content;
  final String? mediaUrl;
  final bool isLocalMedia;
  final String likes;
  final String comments;

  const ImagePostComponent({
    super.key,
    this.id = 'default_id',
    this.isVideo = false,
    required this.profilePic,
    required this.name,
    required this.username,
    required this.time,
    required this.content,
    this.mediaUrl,
    this.isLocalMedia = false,
    this.likes = '1,248',
    this.comments = '42',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF64748B);
    final imageBorderColor = isDark ? Colors.white24 : const Color(0xFFE2E8F0);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(color: imageBorderColor, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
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
                        child: Image.network(
                          profilePic,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: Colors.grey),
                        ),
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
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Inter',
                              height: 17.50 / 14,
                            ),
                          ),
                          Text(
                            'Copenhagen, Denmark • $time',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Inter',
                              height: 17.88 / 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () => _showMoreOptionsBottomSheet(context),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.more_horiz, color: secondaryTextColor),
                  ),
                ),
              ],
            ),
          ),

          // Image Content
          if (mediaUrl != null && mediaUrl!.isNotEmpty)
            InkWell(
              onTap: () {
                Get.to(() => MediaDetailScreen(
                  mediaUrl: mediaUrl!,
                  isLocalMedia: isLocalMedia,
                  isVideo: isVideo,
                ));
              },
              child: Container(
                width: double.infinity,
                color: isDark ? Colors.black : Colors.grey.shade100,
                // Instagram posts are usually 4:5 aspect ratio
                child: AspectRatio(
                  aspectRatio: 4 / 5,
                  child: isLocalMedia
                      ? (kIsWeb
                          ? Image.network(mediaUrl!, fit: BoxFit.cover)
                          : Image.file(File(mediaUrl!), fit: BoxFit.cover))
                      : Image.network(mediaUrl!, fit: BoxFit.cover),
                ),
              ),
            ),

          // Footer / Actions Area
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Action Icons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(() {
                          final isLiked = FeedController.instance.isLiked(id);
                          return InkWell(
                            onTap: () => FeedController.instance.toggleLike(id),
                            child: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border, 
                              color: isLiked ? Colors.red : textColor, 
                              size: 26,
                            ),
                          );
                        }),
                        const SizedBox(width: 20),
                        InkWell(
                          onTap: () => _showCommentsBottomSheet(context),
                          child: Icon(Icons.chat_bubble_outline, color: textColor, size: 26),
                        ),
                        const SizedBox(width: 20),
                        InkWell(
                          onTap: () async {
                            final shareContent = 'Check out this post from $name: $content';
                            try {
                              await Share.share(shareContent);
                            } catch (e) {
                              await Clipboard.setData(ClipboardData(text: shareContent));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Link copied to clipboard!')),
                                );
                              }
                            }
                          },
                          child: Icon(Icons.send_outlined, color: textColor, size: 26),
                        ),
                      ],
                    ),
                    Obx(() {
                      final isSaved = FeedController.instance.isSaved(id);
                      return InkWell(
                        onTap: () => FeedController.instance.toggleSave(id),
                        child: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border, 
                          color: textColor, 
                          size: 26,
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 16),

                // Likes Count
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
                  return Text(
                    '$displayLikes likes',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      height: 20 / 14,
                    ),
                  );
                }),
                const SizedBox(height: 3.5),

                // Username + Caption
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      color: textColor,
                      fontFamily: 'Inter',
                      height: 22.75 / 14,
                    ),
                    children: [
                      TextSpan(
                        text: '$name ',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(
                        text: content,
                        style: const TextStyle(fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3.5),

                // Comments
                Text(
                  'View all $comments comments',
                  style: TextStyle(
                    color: secondaryTextColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Inter',
                    height: 16 / 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCommentsBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF15202B) : Colors.white; // Twitter dark mode color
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
                  separatorBuilder: (context, index) => Divider(color: Colors.grey.withOpacity(0.2)),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : const Color(0xFFE2E8F0),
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
                                      style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '@user${index + 1} • 2h',
                                      style: TextStyle(color: secondaryTextColor, fontSize: 12),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'This is an amazing post! I totally agree with what you said here.',
                                  style: TextStyle(color: textColor, fontSize: 14),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.chat_bubble_outline, size: 14, color: secondaryTextColor),
                                    const SizedBox(width: 16),
                                    Icon(Icons.repeat, size: 14, color: secondaryTextColor),
                                    const SizedBox(width: 16),
                                    Icon(Icons.favorite_border, size: 14, color: secondaryTextColor),
                                  ],
                                )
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
                  border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.2))),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : const Color(0xFFE2E8F0),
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
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[900] : const Color(0xFFF1F5F9),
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
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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

  void _showMoreOptionsBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF15202B) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.only(bottom: 16, top: 12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  _buildOptionItem(context, Icons.info_outline, "Why you're seeing this post", textColor),
                  _buildOptionItem(context, Icons.visibility_off_outlined, "Not interested", textColor),
                  _buildOptionItem(context, Icons.visibility, "Interested", textColor),
                  _buildOptionItem(context, Icons.account_circle_outlined, "About this account", textColor),
                  _buildOptionItem(context, Icons.announcement_outlined, "Report", Colors.red),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionItem(BuildContext context, IconData icon, String title, Color color) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 26, color: color),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
