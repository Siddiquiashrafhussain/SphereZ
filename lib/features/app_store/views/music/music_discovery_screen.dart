import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/music/playlist_details_screen.dart';

class MusicDiscoveryScreen extends StatelessWidget {
  const MusicDiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDarkMode ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1E1E1E);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(CupertinoIcons.arrow_left, color: textColor, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Discovery',
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(CupertinoIcons.search, color: textColor, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Curated for You',
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildCuratedGrid(context, isDarkMode, textColor),
            const SizedBox(height: 32),
            _buildHitsSection('India\'s Biggest Hits', context, textColor),
            const SizedBox(height: 32),
            _buildHitsSection('India\'s Biggest Hits', context, textColor), // Duplicated in design
            const SizedBox(height: 32),
            _buildHitsSection('India\'s Biggest Hits', context, textColor), // Duplicated in design
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCuratedGrid(BuildContext context, bool isDarkMode, Color textColor) {
    final curatedItems = [
      {'title': 'Deep Focus', 'desc': 'Keep calm and focus with ambient and post-rock.', 'tracks': '120 Tracks'},
      {'title': 'Weekend Energy', 'desc': 'Upbeat tracks to get your weekend started.', 'tracks': '84 Tracks'},
      {'title': 'Weekend Energy', 'desc': 'Upbeat tracks to get your weekend started.', 'tracks': '84 Tracks'},
      {'title': 'Weekend Energy', 'desc': 'Upbeat tracks to get your weekend started.', 'tracks': '84 Tracks'},
      {'title': 'Acoustic Chill', 'desc': 'Unwind with soothing acoustic melodies.', 'tracks': '56 Tracks'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: curatedItems.length,
        itemBuilder: (context, index) {
          final item = curatedItems[index];
          return GestureDetector(
            onTap: () => Get.to(() => const PlaylistDetailsScreen()),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://picsum.photos/seed/curated${index + 1}/100/100',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item['title']!,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 13,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item['desc']!,
                        style: TextStyle(
                          color: textColor.withOpacity(0.6),
                          fontSize: 10,
                          fontFamily: 'Inter',
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['tracks']!,
                        style: TextStyle(
                          color: textColor.withOpacity(0.4),
                          fontSize: 9,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHitsSection(String title, BuildContext context, Color textColor) {
    final hits = [
      {'title': 'Chaleya', 'artist': 'Anirudh Ravichander, Arijit Si'},
      {'title': 'O Maahi', 'artist': 'Arijit Singh, Pritam'},
      {'title': 'Heeriye', 'artist': 'Dulquer Salmaan, Jasleen Ro'},
      {'title': 'Maan Meri Jaan', 'artist': 'King'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 190,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: hits.length,
            itemBuilder: (context, index) {
              final hit = hits[index];
              return GestureDetector(
                onTap: () => Get.to(() => const PlaylistDetailsScreen()),
                child: Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Image.network(
                          'https://picsum.photos/seed/hit${title.length}${index + 1}/300/300',
                          width: 140,
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        hit['title']!,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 13,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        hit['artist']!,
                        style: TextStyle(
                          color: textColor.withOpacity(0.6),
                          fontSize: 11,
                          fontFamily: 'Inter',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
