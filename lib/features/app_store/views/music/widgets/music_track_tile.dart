import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MusicTrackTile extends StatelessWidget {
  final String index;
  final String title;
  final String artist;
  final String coverUrl;
  final String duration;
  final bool isPlaying;
  final VoidCallback onTap;

  const MusicTrackTile({
    super.key,
    required this.index,
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.duration,
    this.isPlaying = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1E1E1E);
    final subtitleColor = isDarkMode ? Colors.white54 : const Color(0xFF757575);
    final activeBgColor = isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isPlaying ? activeBgColor : Colors.transparent,
          borderRadius: isPlaying ? BorderRadius.circular(16) : BorderRadius.zero,
        ),
        margin: isPlaying ? const EdgeInsets.symmetric(horizontal: 8.0) : EdgeInsets.zero,
        child: Row(
          children: [
            SizedBox(
              width: 24,
              child: isPlaying
                  ? const Icon(CupertinoIcons.chart_bar_alt_fill, size: 16, color: Color(0xFF1E1E1E))
                  : Text(
                      index,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: subtitleColor,
                      ),
                    ),
            ),
            const SizedBox(width: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                coverUrl,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ),
            ),
            if (isPlaying) ...[
              const Icon(CupertinoIcons.heart_solid, size: 16, color: Color(0xFF9E4751)),
              const SizedBox(width: 12),
            ],
            Text(
              duration,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: subtitleColor,
              ),
            ),
            if (isPlaying) ...[
              const SizedBox(width: 12),
              Icon(CupertinoIcons.ellipsis_vertical, size: 16, color: subtitleColor),
            ],
          ],
        ),
      ),
    );
  }
}
