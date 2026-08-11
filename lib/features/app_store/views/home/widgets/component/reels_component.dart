import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/features/app_store/views/reel/reel_screen.dart';

class ReelsComponent extends StatelessWidget {
  const ReelsComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final textColor = isDark ? Colors.white : const Color(0xFF2A3435);
    final linkColor = isDark ? const Color(0xFFA0A0A0) : const Color(0xFF586061);
    
    // Sample data for the reels
    final reelsData = [
      {'views': '12.4K', 'seed': 'reel1'},
      {'views': '8.2K', 'seed': 'reel2'},
      {'views': '45.1K', 'seed': 'reel3'},
      {'views': '19.7K', 'seed': 'reel4'},
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16), // Adjusted from 8 to 16 for standard margins
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.movie_creation_outlined, // Clapperboard/Reels icon
                      color: textColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Reels',
                      style: TextStyle(
                        color: textColor,
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => Get.to(() => const ReelsScreen(showBackButton: true)),
                  child: Text(
                    'WATCH ALL',
                    style: TextStyle(
                      color: linkColor,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.60,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Scrollable Reels List
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16), // Padding for the start/end of the list
            child: Row(
              children: List.generate(reelsData.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(right: index == reelsData.length - 1 ? 0 : 12),
                  child: GestureDetector(
                    onTap: () => Get.to(() => ReelsScreen(showBackButton: true, initialIndex: index)),
                    child: _buildReelCard(reelsData[index]['views']!, reelsData[index]['seed']!),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReelCard(String views, String seed) {
    return Container(
      width: 144,
      height: 256,
      decoration: BoxDecoration(
        color: const Color(0xFFE9EFF0),
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage('https://picsum.photos/seed/$seed/400/700'), // Placeholder image
          fit: BoxFit.cover,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Gradient overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 128, // 50% of 256
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.60),
                    Colors.black.withOpacity(0),
                  ],
                ),
              ),
            ),
          ),
          // Views count
          Positioned(
            left: 12,
            bottom: 12,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  views,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
