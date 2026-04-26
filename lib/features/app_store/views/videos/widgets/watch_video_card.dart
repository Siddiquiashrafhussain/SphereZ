import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/user_profile/user_profile.dart';
import 'package:sphere/features/app_store/views/videos/video_details_screen.dart';

class WatchVideoCard extends StatelessWidget {
  final String thumbnailUrl;
  final String duration;
  final String profileUrl;
  final String creatorName;
  final bool isVerified;
  final String title;
  final String statsText;

  const WatchVideoCard({
    super.key,
    required this.thumbnailUrl,
    required this.duration,
    required this.profileUrl,
    required this.creatorName,
    this.isVerified = false,
    required this.title,
    required this.statsText,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = isDark ? Colors.grey[400] : const Color(0xFF64748B);
    final borderColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);

    return Container(
      width: double.infinity,
      color: bgColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail with Duration
          GestureDetector(
            onTap: () => Get.to(() => const VideoDetailsScreen()),
            child: Container(
              height: 201.38,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0C000000), // rgba(0, 0, 0, 0.05)
                    offset: Offset(0, 1),
                    blurRadius: 2,
                  )
                ],
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                  thumbnailUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300]),
                ),
                // Play button overlay on hover/active (skipped for now, just duration)
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.80),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      duration,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontFamily: 'Liberation Sans',
                        fontWeight: FontWeight.w700,
                        height: 1.33, // 16 / 12
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ),
          const SizedBox(height: 16),
          // Info Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => Get.to(() => const UserProfileScreen()),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0x1A0F6DF0), // rgba(15, 109, 240, 0.10)
                          border: Border.all(color: borderColor, width: 1),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Image.network(
                          profileUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300]),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Text Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Creator & Badge
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    creatorName,
                                    style: TextStyle(
                                      color: textColor,
                                      fontSize: 14,
                                      fontFamily: 'Liberation Sans',
                                      fontWeight: FontWeight.w700,
                                      height: 1.42, // 20 / 14
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (isVerified) ...[
                                  const SizedBox(width: 4),
                                  const Icon(Icons.verified, color: Color(0xFF0F6DF0), size: 14),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            // Title
                            Text(
                              title,
                              style: TextStyle(
                                color: textColor,
                                fontSize: 18,
                                fontFamily: 'Liberation Sans',
                                fontWeight: FontWeight.w700,
                                height: 1.25, // 22.50 / 18
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            // Stats
                            Text(
                              statsText,
                              style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 14,
                                fontFamily: 'Liberation Sans',
                                fontWeight: FontWeight.w400,
                                height: 1.42, // 20 / 14
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // More Icon
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Icon(
                  Icons.more_vert,
                  color: isDark ? Colors.grey[500] : const Color(0xFF94A3B8),
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
