import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/search/search_screen.dart';
import 'package:sphere/features/app_store/views/notifications/notification_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';
import 'package:sphere/features/app_store/views/friends/data/friends_mock_data.dart';
import 'package:sphere/features/app_store/views/friends/widgets/friend_card.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final appBarIconBg = isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05);
    final appBarIconColor = isDark ? Colors.white : const Color(0xFF5E5E5E);
    final appBarBorderColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);

    return Scaffold(
      backgroundColor: bgColor,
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
                title: Text(
                  'Friends',
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                    fontSize: 24,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                leading: IconButton(
                  icon: Icon(CupertinoIcons.arrow_left, color: appBarIconColor),
                  onPressed: () => Navigator.of(context).pop(),
                ),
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
                        Tab(text: 'Suggestions'),
                        Tab(text: 'Your Friends'),
                        Tab(text: 'Requests'),
                      ],
                    ),
                  ),
                ),
                actions: [
                  _buildHeaderIcon(CupertinoIcons.search, appBarIconBg, appBarIconColor, () => Get.to(() => const SearchScreen())),
                  const SizedBox(width: 10),
                  _buildHeaderIcon(CupertinoIcons.bell, appBarIconBg, appBarIconColor, () => Get.to(() => const NotificationScreen())),
                  const SizedBox(width: 10),
                  _buildHeaderIcon(CupertinoIcons.chat_bubble_text, appBarIconBg, appBarIconColor, () => Get.to(() => const ChatListScreen())),
                  const SizedBox(width: 16),
                ],
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildFeedList(FriendsMockData.suggestions, FriendCardType.suggestion),
              _buildFeedList(FriendsMockData.yourFriends, FriendCardType.yourFriend),
              _buildFeedList(FriendsMockData.requests, FriendCardType.request),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedList(List<FriendModel> friends, FriendCardType type) {
    if (friends.isEmpty) {
      return const Center(child: Text("No items here."));
    }
    
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: friends.length,
      itemBuilder: (context, index) {
        return FriendCard(
          friend: friends[index],
          type: type,
        );
      },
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
