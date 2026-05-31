import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/friends/data/friends_mock_data.dart';

enum FriendCardType { suggestion, yourFriend, request }

class FriendCard extends StatelessWidget {
  final FriendModel friend;
  final FriendCardType type;

  const FriendCard({
    super.key,
    required this.friend,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF64748B);
    final borderColor = isDark ? Colors.white24 : const Color(0xFFF1F5F9);
    
    // Primary Button Colors
    final primaryBtnBg = isDark ? Colors.white : Colors.black;
    final primaryBtnText = isDark ? Colors.black : Colors.white;
    
    // Secondary Button Colors
    final secondaryBtnBg = isDark ? Colors.grey[800]! : const Color(0xFFF1F5F9);
    final secondaryBtnText = isDark ? Colors.white : Colors.black;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: borderColor, width: 1),
              image: DecorationImage(
                image: NetworkImage(friend.avatarUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  friend.name,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                if (type == FriendCardType.yourFriend && friend.status.isNotEmpty) ...[
                  Text(
                    friend.status,
                    style: TextStyle(
                      color: friend.status == 'Online' ? Colors.green : secondaryTextColor,
                      fontSize: 13,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ] else ...[
                  Text(
                    '${friend.mutualFriends} mutual friends',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 13,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          
          // Action Buttons based on Type
          _buildActionButtons(primaryBtnBg, primaryBtnText, secondaryBtnBg, secondaryBtnText, secondaryTextColor),
        ],
      ),
    );
  }

  Widget _buildActionButtons(Color primaryBg, Color primaryText, Color secondaryBg, Color secondaryText, Color iconColor) {
    switch (type) {
      case FriendCardType.suggestion:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildButton('Remove', secondaryBg, secondaryText),
            const SizedBox(width: 8),
            _buildButton('Add Friend', primaryBg, primaryText),
          ],
        );
      case FriendCardType.request:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildButton('Decline', secondaryBg, secondaryText),
            const SizedBox(width: 8),
            _buildButton('Accept', primaryBg, primaryText),
          ],
        );
      case FriendCardType.yourFriend:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildButton('Message', secondaryBg, secondaryText),
            const SizedBox(width: 8),
            Icon(Icons.more_horiz, color: iconColor),
          ],
        );
    }
  }

  Widget _buildButton(String label, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 13,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
