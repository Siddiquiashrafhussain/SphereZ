import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/search/search_screen.dart';
import 'package:sphere/features/app_store/views/notifications/notification_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';
import 'package:sphere/features/app_store/views/videos/widgets/watch_video_card.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/post_component.dart';

class TrendingScreen extends StatelessWidget {
  const TrendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final appBarIconBg = isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05);
    final appBarIconColor = isDark ? Colors.white : const Color(0xFF5E5E5E);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: appBarIconBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(CupertinoIcons.arrow_left, color: appBarIconColor, size: 20),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'Trending',
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 24,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildHeaderIcon(CupertinoIcons.search, appBarIconBg, appBarIconColor, () => Get.to(() => const SearchScreen())),
                      const SizedBox(width: 10),
                      _buildHeaderIcon(CupertinoIcons.bell, appBarIconBg, appBarIconColor, () => Get.to(() => const NotificationScreen())),
                      const SizedBox(width: 10),
                      _buildHeaderIcon(CupertinoIcons.chat_bubble_text, appBarIconBg, appBarIconColor, () => Get.to(() => const ChatListScreen())),
                    ],
                  ),
                ],
              ),
            ),

            // Trending Feed
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                children: [
                  _buildSectionTitle('Trending Topics', isDark),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildTrendingTopic('#FlutterDev', '25.4K Posts', 'https://images.unsplash.com/photo-1607706189992-eae578626c86', isDark),
                        const SizedBox(width: 12),
                        _buildTrendingTopic('#Design2024', '18.2K Posts', 'https://images.unsplash.com/photo-1561070791-2526d30994b5', isDark),
                        const SizedBox(width: 12),
                        _buildTrendingTopic('#AIArt', '40.1K Posts', 'https://images.unsplash.com/photo-1620641788421-7a1c342ea42e', isDark),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Top Videos', isDark),
                  const SizedBox(height: 12),
                  const WatchVideoCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
                    duration: '15:49',
                    profileUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
                    creatorName: 'Tech Insights',
                    isVerified: true,
                    title: 'How to build a Modern Website\nWith Next.js & Tailwind',
                    statsText: '1.2M views • 2 weeks ago',
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Trending Posts', isDark),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: PostComponent(), // Using the existing PostComponent
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        title,
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 18,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildTrendingTopic(String tag, String count, String bgUrl, bool isDark) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(bgUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withOpacity(0.2),
              Colors.black.withOpacity(0.8),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tag,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              count,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 11,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, Color bgColor, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            icon,
            color: iconColor,
            size: 20,
          ),
        ),
      ),
    );
  }
}
