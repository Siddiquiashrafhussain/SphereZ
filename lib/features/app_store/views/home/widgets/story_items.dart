import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/features/app_store/views/story/story_view_screen.dart';

class StoryScreen extends StatelessWidget {
  const StoryScreen({super.key});

  static const List<StoryUser> _mockUsers = [
    StoryUser(
      username: 'You',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=1', duration: const Duration(seconds: 5), timeAgo: '1h'),
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=2', duration: const Duration(seconds: 3), timeAgo: '2h'),
      ],
    ),
    StoryUser(
      username: 'Alex_Cooks',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=3', duration: const Duration(seconds: 4), timeAgo: '3h'),
      ],
    ),
    StoryUser(
      username: 'TechDaily',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=4', duration: const Duration(seconds: 5), timeAgo: '4h'),
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=5', duration: const Duration(seconds: 5), timeAgo: '4h'),
      ],
    ),
    StoryUser(
      username: 'YogaFlow',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=6', duration: const Duration(seconds: 6), timeAgo: '5h'),
      ],
    ),
    StoryUser(
      username: 'Sarah_J',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=7', duration: const Duration(seconds: 5), timeAgo: '6h'),
      ],
    ),
    StoryUser(
      username: 'M_Travels',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
      stories: [
        StoryItem(mediaUrl: 'https://picsum.photos/400/800?random=8', duration: const Duration(seconds: 4), timeAgo: '8h'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: 100, // Reduced height to fit UI closer
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (int i = 0; i < _mockUsers.length; i++)
            _storyItem(
              userIndex: i,
              name: _mockUsers[i].username,
              imageUrl: _mockUsers[i].avatarUrl,
              isYou: i == 0,
              isGradient: i > 0 && i < 4, // Just a visual example
              isDark: isDark,
            ),
        ],
      ),
    );
  }

  Widget _storyItem({
    required int userIndex,
    required String name,
    required String imageUrl,
    bool isYou = false,
    bool isGradient = false,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: GestureDetector(
        onTap: () => Get.to(() => StoryViewScreen(
              users: _mockUsers,
              initialUserIndex: userIndex,
            ), transition: Transition.fadeIn),
        child: Column(
          children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: isGradient ? null : (isDark ? Colors.grey[800] : const Color(0xFFE2E8F0)),
                  gradient: isGradient
                      ? const LinearGradient(
                          colors: [Color(0xFF0FF038), Color(0xFF93FDED)],
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                        )
                      : null,
                ),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: isDark ? Colors.black : Colors.white, width: 2),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              if (isYou)
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white : const Color(0xFF0F172A),
                      shape: BoxShape.circle,
                      border: Border.all(color: isDark ? Colors.black : Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        '+',
                        style: TextStyle(
                          color: isDark ? Colors.black : Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 72,
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
