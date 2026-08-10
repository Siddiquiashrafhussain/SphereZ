import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/videos/watch_screen.dart';
import 'package:sphere/features/app_store/views/live/live_home_screen.dart';
import 'package:sphere/features/app_store/views/music/music_discovery_screen.dart';
import 'package:sphere/features/app_store/views/streaming/streaming_home_screen.dart';
import 'package:sphere/features/app_store/views/sport/sports_home_screen.dart';
import 'package:sphere/features/app_store/views/trending/trending_screen.dart';
import 'package:sphere/features/app_store/views/friends/friends_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';
import 'package:sphere/features/app_store/views/history/history_screen.dart';
import 'package:sphere/features/app_store/views/saved/saved_screen.dart';
import 'package:sphere/features/app_store/views/downloads/downloads_screen.dart';

import 'package:sphere/common/controllers/theme_controller.dart';

class DrawerScreen extends StatefulWidget {
  final bool collapsed;

  const DrawerScreen({super.key, this.collapsed = false});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  String? _selectedItem; // null initially so nothing is selected

  void _handleItemTapped(String label) {
    setState(() {
      _selectedItem = label;
    });

    // Provide a small delay for the user to see the selection animation,
    // then close the drawer (or navigate to a new screen).
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        Navigator.pop(context);
        if (label == 'Video') {
          Get.to(() => const WatchScreen());
        } else if (label == 'Live') {
          Get.to(() => const LiveHomeScreen());
        } else if (label == 'Music') {
          Get.to(() => const MusicDiscoveryScreen());
        } else if (label == 'Streaming') {
          Get.to(() => const StreamingHomeScreen());
        } else if (label == 'Trending') {
          Get.to(() => const TrendingScreen());
        } else if (label == 'Friends') {
          Get.to(() => const FriendsScreen());
        } else if (label == 'Messages') {
          Get.to(() => const ChatListScreen());
        } else if (label == 'History') {
          Get.to(() => const HistoryScreen());
        } else if (label == 'Saved') {
          Get.to(() => const SavedScreen());
        } else if (label == 'Downloads') {
          Get.to(() => const DownloadsScreen());
        } else if (label == 'Sports') {
          Get.to(() => const SportsHomeScreen());
        }
        // Add other navigation logic here based on 'label'
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDarkMode ? const Color(0xFF09090B) : Colors.white;

    return Drawer(
      width: 312,
      backgroundColor: bgColor,
      elevation: 0,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          _buildHeader(context, isDarkMode),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.play_circle,
                  label: 'Video',
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.antenna_radiowaves_left_right,
                  label: 'Streaming',
                ),
                _buildMenuItem(context, icon: CupertinoIcons.tv, label: 'Live'),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.music_note_2,
                  label: 'Music',
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.sportscourt,
                  label: 'Sports',
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.graph_square,
                  label: 'Trending',
                ),

                const SizedBox(height: 12),
                _buildDivider(isDarkMode),
                const SizedBox(height: 12),

                _buildSectionTitle('DISCOVER', isDarkMode),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.person_2,
                  label: 'Friends',
                  showArrow: true,
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.chat_bubble_2,
                  label: 'Messages',
                  showArrow: true,
                ),

                const SizedBox(height: 12),
                _buildDivider(isDarkMode),
                const SizedBox(height: 12),

                _buildSectionTitle('LIBRARY', isDarkMode),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.clock,
                  label: 'History',
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.bookmark,
                  label: 'Saved',
                ),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.cloud_download,
                  label: 'Downloads',
                ),

                const SizedBox(height: 12),
                _buildDivider(isDarkMode),
                const SizedBox(height: 12),

                _buildSectionTitle('YOUR ACCOUNT', isDarkMode),
                _buildMenuItem(
                  context,
                  icon: CupertinoIcons.question_circle,
                  label: 'Help',
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.only(left: 24, right: 16, top: 24, bottom: 20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color:
                isDarkMode
                    ? Colors.white.withOpacity(0.05)
                    : Colors.black.withOpacity(0.05),
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Menu',
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black,
                fontSize: 22,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      isDarkMode
                          ? Colors.white.withOpacity(0.05)
                          : Colors.black.withOpacity(0.03),
                ),
                child: Icon(
                  CupertinoIcons.xmark,
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12, top: 8),
      child: Text(
        title,
        style: TextStyle(
          color: isDarkMode ? Colors.white54 : Colors.black54,
          fontSize: 11,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Divider(
        color:
            isDarkMode
                ? Colors.white.withOpacity(0.05)
                : Colors.black.withOpacity(0.05),
        height: 1,
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    bool showArrow = false,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final isSelected = _selectedItem == label;

    // Premium Monochrome Palette
    final activeTextColor = isDarkMode ? Colors.black : Colors.white;
    final inactiveTextColor =
        isDarkMode
            ? Colors.white.withOpacity(0.85)
            : Colors.black.withOpacity(0.75);
    final activeBgColor = isDarkMode ? Colors.white : Colors.black;
    final hoverBgColor =
        isDarkMode
            ? Colors.white.withOpacity(0.05)
            : Colors.black.withOpacity(0.03);

    final color = isSelected ? activeTextColor : inactiveTextColor;
    final bgColor = isSelected ? activeBgColor : Colors.transparent;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        onTap: () => _handleItemTapped(label),
        borderRadius: BorderRadius.circular(12),
        hoverColor: hoverBgColor,
        splashColor: hoverBgColor,
        highlightColor: hoverBgColor,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 22),
                  const SizedBox(width: 16),
                  Text(
                    label,
                    style: TextStyle(
                      color: color,
                      fontSize: 15,
                      fontFamily: 'Inter',
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
              if (showArrow)
                Icon(
                  CupertinoIcons.chevron_right,
                  color:
                      isSelected
                          ? activeTextColor.withOpacity(0.5)
                          : inactiveTextColor.withOpacity(0.3),
                  size: 16,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        isDarkMode
            ? Colors.white.withOpacity(0.85)
            : Colors.black.withOpacity(0.75);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                isDarkMode ? CupertinoIcons.moon : CupertinoIcons.sun_max,
                color: textColor,
                size: 22,
              ),
              const SizedBox(width: 16),
              Text(
                'Dark Mode',
                style: TextStyle(
                  color: textColor,
                  fontSize: 15,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          Obx(() {
            final themeController = Get.find<ThemeController>();
            return CupertinoSwitch(
              value: themeController.isDarkMode,
              onChanged: (value) => themeController.toggleTheme(),
              activeColor: isDarkMode ? Colors.white : Colors.black,
              trackColor: isDarkMode ? Colors.white24 : Colors.black12,
            );
          }),
        ],
      ),
    );
  }
}
