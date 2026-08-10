import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class ConnectionsScreen extends StatelessWidget {
  final int initialIndex;

  const ConnectionsScreen({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF09090B) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = const Color(0xFF64748B);

    return DefaultTabController(
      initialIndex: initialIndex,
      length: 2,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          backgroundColor: bgColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Alex Rivera',
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inter',
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            indicatorColor: textColor,
            indicatorWeight: 2,
            labelColor: textColor,
            unselectedLabelColor: secondaryTextColor,
            labelStyle: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            tabs: const [
              Tab(text: '52.8K Followers'),
              Tab(text: '842 Following'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildFollowersList(isDark, textColor, secondaryTextColor),
            _buildFollowingList(isDark, textColor, secondaryTextColor),
          ],
        ),
      ),
    );
  }

  Widget _buildFollowersList(bool isDark, Color textColor, Color secondaryTextColor) {
    final followers = [
      {'name': 'Sarah Jenkins', 'username': '@sarah_j', 'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150', 'isFollowing': false},
      {'name': 'Tech Daily', 'username': '@techdaily', 'avatar': 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?w=150', 'isFollowing': true},
      {'name': 'Marcus Travels', 'username': '@m_travels', 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', 'isFollowing': false},
      {'name': 'YogaFlow', 'username': '@yogaflow', 'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150', 'isFollowing': false},
      {'name': 'Gaming Pro', 'username': '@gamingpro', 'avatar': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=150', 'isFollowing': true},
    ];

    return ListView.builder(
      itemCount: followers.length,
      itemBuilder: (context, index) {
        final user = followers[index];
        return _buildUserTile(user, isDark, textColor, secondaryTextColor, isFollowerList: true);
      },
    );
  }

  Widget _buildFollowingList(bool isDark, Color textColor, Color secondaryTextColor) {
    final following = [
      {'name': 'Tech Daily', 'username': '@techdaily', 'avatar': 'https://images.unsplash.com/photo-1599566150163-29194dcaad36?w=150', 'isFollowing': true},
      {'name': 'Gaming Pro', 'username': '@gamingpro', 'avatar': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=150', 'isFollowing': true},
      {'name': 'Design Co', 'username': '@designco', 'avatar': 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=150', 'isFollowing': true},
      {'name': 'Nature Escapes', 'username': '@nature_escapes', 'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150', 'isFollowing': true},
    ];

    return ListView.builder(
      itemCount: following.length,
      itemBuilder: (context, index) {
        final user = following[index];
        return _buildUserTile(user, isDark, textColor, secondaryTextColor, isFollowerList: false);
      },
    );
  }

  Widget _buildUserTile(Map<String, dynamic> user, bool isDark, Color textColor, Color secondaryTextColor, {required bool isFollowerList}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        radius: 24,
        backgroundImage: NetworkImage(user['avatar']),
      ),
      title: Text(
        user['name'],
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        user['username'],
        style: TextStyle(
          color: secondaryTextColor,
          fontFamily: 'Inter',
          fontSize: 13,
        ),
      ),
      trailing: _ConnectionButton(isFollowing: user['isFollowing'], isDark: isDark, isFollowerList: isFollowerList),
    );
  }
}

class _ConnectionButton extends StatefulWidget {
  final bool isFollowing;
  final bool isDark;
  final bool isFollowerList;

  const _ConnectionButton({required this.isFollowing, required this.isDark, this.isFollowerList = false});

  @override
  State<_ConnectionButton> createState() => _ConnectionButtonState();
}

class _ConnectionButtonState extends State<_ConnectionButton> {
  late bool _isFollowing;

  @override
  void initState() {
    super.initState();
    _isFollowing = widget.isFollowing;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isFollowing = !_isFollowing;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: _isFollowing
              ? (widget.isDark ? Colors.white12 : Colors.black12)
              : (widget.isDark ? Colors.white : Colors.black),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          _isFollowing ? 'Following' : (widget.isFollowerList ? 'Follow Back' : 'Follow'),
          style: TextStyle(
            color: _isFollowing
                ? (widget.isDark ? Colors.white : Colors.black)
                : (widget.isDark ? Colors.black : Colors.white),
            fontWeight: FontWeight.w600,
            fontSize: 13,
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }
}
