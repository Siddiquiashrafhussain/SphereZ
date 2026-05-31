import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/chat/chat_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Row(
          children: [
            Text(
              'ashraf_h',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Icon(Icons.keyboard_arrow_down, color: textColor),
          ],
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(CupertinoIcons.square_pencil, color: textColor, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  style: TextStyle(color: textColor, fontSize: 16),
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: secondaryTextColor, fontSize: 16),
                    prefixIcon: Icon(CupertinoIcons.search, color: secondaryTextColor, size: 20),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),
            
            // Active Now Section
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 8),
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return _buildActiveUser(
                      context: context,
                      name: 'user_$index',
                      avatarUrl: 'https://picsum.photos/seed/user${index + 10}/150/150',
                    );
                  },
                ),
              ),
            ),
            
            // Messages Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Messages',
                    style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    'Requests',
                    style: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ],
              ),
            ),
            
            // Chat List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) {
                final isUnread = index < 2; // First 2 are unread
                return _buildChatTile(
                  context: context,
                  name: 'Friend $index',
                  messagePreview: isUnread ? 'Sent you a new reel.' : 'Reacted ❤️ to your message',
                  timeAgo: '${index + 1}h',
                  avatarUrl: 'https://picsum.photos/seed/user${index + 20}/150/150',
                  isUnread: isUnread,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveUser({
    required BuildContext context,
    required String name,
    required String avatarUrl,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final bgColor = isDark ? Colors.black : Colors.white;

    return GestureDetector(
      onTap: () => Get.to(() => ChatScreen(
        username: name,
        profilePic: avatarUrl,
      )),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Stack(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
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
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: bgColor, width: 3),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: TextStyle(color: textColor, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ));
  }

  Widget _buildChatTile({
    required BuildContext context,
    required String name,
    required String messagePreview,
    required String timeAgo,
    required String avatarUrl,
    required bool isUnread,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(avatarUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(
        name,
        style: TextStyle(
          color: textColor,
          fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
          fontSize: 15,
        ),
      ),
      subtitle: Text(
        '$messagePreview · $timeAgo',
        style: TextStyle(
          color: isUnread ? textColor : secondaryTextColor,
          fontWeight: isUnread ? FontWeight.w600 : FontWeight.normal,
          fontSize: 13,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: isUnread
          ? Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: textColor,
                shape: BoxShape.circle,
              ),
            )
          : Icon(CupertinoIcons.camera, color: secondaryTextColor, size: 22),
      onTap: () => Get.to(() => ChatScreen(
        username: name,
        profilePic: avatarUrl,
      )),
    );
  }
}
