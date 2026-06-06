import 'package:flutter/material.dart';

void showVideoOptionsBottomSheet(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1F1F1F) : Colors.white;
  final textColor = isDark ? Colors.white : Colors.black;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            _buildOptionItem(context, Icons.bookmark_border, 'Save', textColor),
            _buildOptionItem(context, Icons.file_download_outlined, 'Download', textColor),
            _buildOptionItem(context, Icons.reply_outlined, 'Share', textColor), // Arrow icon for share like the screenshot
            _buildOptionItem(context, Icons.block, 'Not interested', textColor),
            _buildOptionItem(context, Icons.remove_circle_outline, 'Don\'t recommend channel', textColor),
            _buildOptionItem(context, Icons.outlined_flag, 'Report', textColor),
          ],
        ),
      );
    },
  );
}

Widget _buildOptionItem(BuildContext context, IconData icon, String text, Color textColor) {
  return InkWell(
    onTap: () {
      Navigator.pop(context);
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 24, color: textColor),
          const SizedBox(width: 20),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

void showLiveVideoOptionsBottomSheet(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bgColor = isDark ? const Color(0xFF1F1F1F) : Colors.white;
  final textColor = isDark ? Colors.white : Colors.black;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            _buildOptionItem(context, Icons.bookmark_border, 'Save', textColor),
            _buildOptionItem(context, Icons.reply_outlined, 'Share', textColor),
            Divider(color: Colors.grey.withOpacity(0.2)),
            _buildOptionItem(context, Icons.outlined_flag, 'Report', textColor),
          ],
        ),
      );
    },
  );
}
