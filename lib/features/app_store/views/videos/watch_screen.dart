import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/videos/widgets/watch_video_card.dart';
import 'package:sphere/features/app_store/views/search/search_screen.dart';
import 'package:sphere/features/app_store/views/notifications/notification_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';

class WatchScreen extends StatelessWidget {
  const WatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : Colors.white;
    final appBarBorderColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final iconBgColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final iconColor = isDark ? Colors.white : const Color(0xFF334155);

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xFFF5F7F8),
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                backgroundColor: bgColor,
                elevation: 0,
                scrolledUnderElevation: 0,
                pinned: true,
                floating: true,
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(50),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: appBarBorderColor, width: 1),
                      ),
                    ),
                    child: TabBar(
                      indicatorColor: isDark ? Colors.white : Colors.black,
                      indicatorWeight: 3,
                      labelColor: isDark ? Colors.white : Colors.black,
                      unselectedLabelColor: const Color(0xFF64748B),
                      labelStyle: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                      tabs: const [
                        Tab(text: 'For You'),
                        Tab(text: 'Following'),
                        Tab(text: 'Trending'),
                      ],
                    ),
                  ),
                ),
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                actions: [
                  _buildAppbarIcon(CupertinoIcons.search, iconBgColor, iconColor, () => Get.to(() => const SearchScreen())),
                  const SizedBox(width: 12),
                  _buildAppbarIcon(CupertinoIcons.bell, iconBgColor, iconColor, () => Get.to(() => const NotificationScreen())),
                  const SizedBox(width: 12),
                  _buildAppbarIcon(CupertinoIcons.chat_bubble_text, iconBgColor, iconColor, () => Get.to(() => const ChatListScreen())),
                  const SizedBox(width: 16),
                ],
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildFeed(isDark),
              _buildFeed(isDark), // Same placeholder data for now
              _buildFeed(isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppbarIcon(IconData icon, Color bgColor, Color iconColor, VoidCallback onTap) {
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

  Widget _buildFeed(bool isDark) {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        WatchVideoCard(
          thumbnailUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
          duration: '15:49',
          profileUrl: 'https://i.pravatar.cc/150?img=11',
          creatorName: 'Tech Insights',
          isVerified: true,
          title: 'How to build a Modern Website\nWith Next.js & Tailwind',
          statsText: '1.2M views • 2 weeks ago',
        ),
        WatchVideoCard(
          thumbnailUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
          duration: '10:20',
          profileUrl: 'https://i.pravatar.cc/150?img=12',
          creatorName: 'Future Tech',
          isVerified: false,
          title: 'Top 10 Gadgets of 2024: The\nUltimate Guide',
          statsText: '850K views • 3 days ago',
        ),
        WatchVideoCard(
          thumbnailUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
          duration: '05:15',
          profileUrl: 'https://i.pravatar.cc/150?img=13',
          creatorName: 'Wanderlust Vlogs',
          isVerified: true,
          title: 'Hidden Gems: Travel the Swiss\nAlps on a Budget',
          statsText: '42K views • 5 hours ago',
        ),
        SizedBox(height: 96), // Bottom padding
      ],
    );
  }
}
