import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/common/widgets/follow_button.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';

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

  const PostComponent({
    super.key,
    this.id = 'default_post',
    this.profilePic = 'https://api.dicebear.com/7.x/avataaars/png?seed=TechEnthusiast',
    this.name = 'Tech Enthusiast',
    this.username = '@tech_guru',
    this.time = '2h',
    this.content = 'Exploring the latest in AI and robotics. The future is closer than we think! Just saw some incredible advancements in neural networks today. 🤖✨ #AI #TechTrends #Future',
    this.mediaUrl = 'https://picsum.photos/seed/post1/600/337',
    this.views = '12.5K',
    this.likes = '1.2K',
    this.comments = '85',
    this.shares = '42',
    this.showFollowButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF64748B);
    final contentTextColor = isDark ? Colors.grey[300]! : const Color(0xFF334155);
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
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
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
                      child: Image.network(
                        profilePic,
                        fit: BoxFit.cover,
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
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  borderRadius: 9999.0,
                  customFollowWidget: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
              onTap: () {},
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
                  child: Image.network(
                    mediaUrl!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          // Bottom Actions
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: borderColor, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionItem(Icons.visibility_outlined, views, secondaryTextColor),
                Obx(() {
                  final isLiked = FeedController.instance.isLiked(id);
                  return _buildActionItem(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    likes,
                    isLiked ? Colors.red : secondaryTextColor,
                    onTap: () => FeedController.instance.toggleLike(id),
                  );
                }),
                _buildActionItem(Icons.chat_bubble_outline, comments, secondaryTextColor),
                _buildActionItem(Icons.repeat, shares, secondaryTextColor),
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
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

  Widget _buildActionItem(IconData icon, String text, Color color, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: color,
              size: 18,
            ),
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
}
