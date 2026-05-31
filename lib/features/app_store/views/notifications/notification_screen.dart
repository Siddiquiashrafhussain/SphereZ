import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Text(
          'Notifications',
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Today', textColor),
          _buildFollowNotification(
            context: context,
            username: 'alex_cooks',
            timeAgo: '2h',
            avatarUrl: 'https://picsum.photos/seed/u11/150/150',
            isFollowing: false,
          ),
          _buildLikeNotification(
            context: context,
            username: 'sarah_j',
            timeAgo: '4h',
            avatarUrl: 'https://picsum.photos/seed/u5/150/150',
            postThumbnailUrl: 'https://picsum.photos/seed/n1/100/100',
            content: 'liked your reel.',
          ),
          _buildCommentNotification(
            context: context,
            username: 'tech_guru',
            timeAgo: '5h',
            avatarUrl: 'https://picsum.photos/seed/u15/150/150',
            postThumbnailUrl: 'https://picsum.photos/seed/n2/100/100',
            comment: 'This is amazing! Thanks for sharing.',
          ),
          
          _buildSectionHeader('This Week', textColor),
          _buildFollowNotification(
            context: context,
            username: 'travel_diaries',
            timeAgo: '2d',
            avatarUrl: 'https://picsum.photos/seed/u33/150/150',
            isFollowing: true,
          ),
          _buildLikeNotification(
            context: context,
            username: 'mike.dev',
            timeAgo: '3d',
            avatarUrl: 'https://picsum.photos/seed/u8/150/150',
            postThumbnailUrl: 'https://picsum.photos/seed/n3/100/100',
            content: 'liked your post.',
          ),
          _buildLikeNotification(
            context: context,
            username: 'emma_designs',
            timeAgo: '4d',
            avatarUrl: 'https://picsum.photos/seed/u22/150/150',
            postThumbnailUrl: 'https://picsum.photos/seed/n4/100/100',
            content: 'liked your comment: "Love the color palette!"',
          ),
          
          _buildSectionHeader('Earlier', textColor),
          _buildFollowNotification(
            context: context,
            username: 'john_doe',
            timeAgo: '1w',
            avatarUrl: 'https://picsum.photos/seed/u50/150/150',
            isFollowing: true,
          ),
          _buildCommentNotification(
            context: context,
            username: 'jane_smith',
            timeAgo: '2w',
            avatarUrl: 'https://picsum.photos/seed/u44/150/150',
            postThumbnailUrl: 'https://picsum.photos/seed/n5/100/100',
            comment: 'Could you do a tutorial on this?',
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFollowNotification({
    required BuildContext context,
    required String username,
    required String timeAgo,
    required String avatarUrl,
    required bool isFollowing,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryColor = isDark ? Colors.grey[400] : Colors.grey[600];
    
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          image: DecorationImage(
            image: NetworkImage(avatarUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: RichText(
        text: TextSpan(
          style: TextStyle(color: textColor, fontSize: 14, fontFamily: 'Inter'),
          children: [
            TextSpan(text: username, style: const TextStyle(fontWeight: FontWeight.bold)),
            const TextSpan(text: ' started following you. '),
            TextSpan(text: timeAgo, style: TextStyle(color: secondaryColor, fontSize: 13)),
          ],
        ),
      ),
      trailing: FollowButton(
        userId: username,
        initialIsFollowing: isFollowing,
        customFollowWidget: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'Follow',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        customFollowingWidget: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[800] : Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Following',
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
      onTap: () => Get.to(() => const UserProfileScreen()),
    );
  }

  Widget _buildLikeNotification({
    required BuildContext context,
    required String username,
    required String timeAgo,
    required String avatarUrl,
    required String postThumbnailUrl,
    required String content,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryColor = isDark ? Colors.grey[400] : Colors.grey[600];

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Stack(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              image: DecorationImage(
                image: NetworkImage(avatarUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.all(color: isDark ? Colors.black : Colors.white, width: 2),
              ),
              child: const Icon(Icons.favorite, color: Colors.white, size: 10),
            ),
          ),
        ],
      ),
      title: RichText(
        text: TextSpan(
          style: TextStyle(color: textColor, fontSize: 14, fontFamily: 'Inter'),
          children: [
            TextSpan(text: username, style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: ' $content '),
            TextSpan(text: timeAgo, style: TextStyle(color: secondaryColor, fontSize: 13)),
          ],
        ),
      ),
      trailing: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(postThumbnailUrl, width: 44, height: 44, fit: BoxFit.cover),
      ),
      onTap: () => Get.to(() => const UserProfileScreen()),
    );
  }

  Widget _buildCommentNotification({
    required BuildContext context,
    required String username,
    required String timeAgo,
    required String avatarUrl,
    required String postThumbnailUrl,
    required String comment,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryColor = isDark ? Colors.grey[400] : Colors.grey[600];

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          image: DecorationImage(
            image: NetworkImage(avatarUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: RichText(
        text: TextSpan(
          style: TextStyle(color: textColor, fontSize: 14, fontFamily: 'Inter'),
          children: [
            TextSpan(text: username, style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: ' commented: "$comment" '),
            TextSpan(text: timeAgo, style: TextStyle(color: secondaryColor, fontSize: 13)),
          ],
        ),
      ),
      trailing: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(postThumbnailUrl, width: 44, height: 44, fit: BoxFit.cover),
      ),
      onTap: () => Get.to(() => const UserProfileScreen()),
    );
  }
}
