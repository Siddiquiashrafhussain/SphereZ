import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/live/widgets/live_feed_card.dart';
import 'package:sphere/features/app_store/views/search/search_screen.dart';
import 'package:sphere/features/app_store/views/notifications/notification_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';
import 'package:sphere/features/app_store/views/random_chat/random_chat_screen.dart';

import 'package:sphere/features/app_store/views/profile/profile_screen.dart';

class LiveHomeScreen extends StatelessWidget {
  const LiveHomeScreen({super.key});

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
                  Row(
                    children: [
                      _buildHeaderIcon(CupertinoIcons.search, appBarIconBg, appBarIconColor, () => Get.to(() => const SearchScreen())),
                      const SizedBox(width: 10),
                      _buildHeaderIcon(CupertinoIcons.bell, appBarIconBg, appBarIconColor, () => Get.to(() => const NotificationScreen())),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () => Get.to(() => const ProfileScreen()),
                        child: const CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=You'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Filter Pills
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                children: [
                  _buildPill('All', true, isDark),
                  _buildPill('Gaming', false, isDark),
                  _buildPill('Music', false, isDark),
                  _buildPill('Tech', false, isDark),
                  _buildPill('Art', false, isDark),
                ],
              ),
            ),

            // Feed
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(0, 16, 0, 100),
                children: const [
                  LiveFeedCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c',
                    title: 'Live Coding: Building a\nTwitter Clone',
                    creatorName: 'Code With Me',
                    viewers: '12.5k watching',
                    avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=CodeWithMe',
                    isVerified: true,
                    tags: ['Programming', 'English'],
                  ),
                  SizedBox(height: 40),
                  LiveFeedCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1542751371-adc38448a05e',
                    title: 'World Finals: The Ultimate\nShowdown',
                    creatorName: 'Global Gaming League',
                    viewers: '8.2k watching',
                    avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=GamingLeague',
                    isVerified: true,
                    tags: ['Esports', 'Gaming'],
                  ),
                  SizedBox(height: 40),
                  LiveFeedCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
                    title: 'Designing a modern UI\nwith Figma',
                    creatorName: 'Design Pro',
                    viewers: '3.4k watching',
                    avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=DesignPro',
                    isVerified: false,
                    tags: ['Design', 'UI/UX'],
                  ),
                ],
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

  Widget _buildPill(String label, bool isSelected, bool isDark) {
    final activeBg = isDark ? Colors.white : const Color(0xFFE4E9EA);
    final activeText = isDark ? Colors.black : const Color(0xFF2D3435);
    final inactiveBg = Colors.transparent;
    final inactiveText = isDark ? Colors.grey[400]! : const Color(0xFF596061);

    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? activeBg : inactiveBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? activeText : inactiveText,
          fontSize: 14,
          fontFamily: 'Inter',
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}
