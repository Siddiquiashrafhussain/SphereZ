import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/music/music_player_screen.dart';
import 'package:sphere/features/app_store/views/music/widgets/music_track_tile.dart';

class PlaylistDetailsScreen extends StatelessWidget {
  const PlaylistDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDarkMode ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1E1E1E);
    final subtitleColor = isDarkMode ? Colors.white54 : const Color(0xFF757575);

    // Mock data
    final tracks = [
      {'title': 'Tum Hi Ho (Remix)', 'artist': 'Arijit Singh, DJ Chetas', 'duration': '4:22'},
      {'title': 'Kala Chashma', 'artist': 'Amar Arshi, Badshah, Neha Kakkar', 'duration': '3:07'},
      {'title': 'Nashe Si Chadh Gayi', 'artist': 'Arijit Singh, Caralisa Monteiro', 'duration': '3:58'},
      {'title': 'Garmi (feat. Nora Fatehi)', 'artist': 'Badshah, Neha Kakkar', 'duration': '3:02', 'isPlaying': true},
      {'title': 'Bom Diggy Diggy', 'artist': 'Zack Knight, Jasmin Walia', 'duration': '3:30'},
      {'title': 'The Humma Song', 'artist': 'A.R. Rahman, Badshah, Tanishk Bagchi', 'duration': '2:59'},
    ];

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
          'Library',
          style: TextStyle(
            color: textColor,
            fontSize: 14,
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
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Center(
                  child: Hero(
                    tag: 'album_art',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        'https://picsum.photos/seed/bollywood/250/250',
                        width: 250,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURATED COLLECTION',
                        style: TextStyle(
                          color: subtitleColor,
                          fontSize: 8,
                          letterSpacing: 1.2,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Bollywood DJ Songs',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 26,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'The ultimate high-energy mix of Bollywood dance hits, contemporary remixes, and chart-topping party anthems. Hand-picked for the perfect groove.',
                        style: TextStyle(
                          color: subtitleColor,
                          fontSize: 11,
                          fontFamily: 'Inter',
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(CupertinoIcons.heart, size: 12, color: subtitleColor),
                          const SizedBox(width: 4),
                          Text(
                            '2.4K LIKES',
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 9,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Icon(CupertinoIcons.clock, size: 12, color: subtitleColor),
                          const SizedBox(width: 4),
                          Text(
                            '2H 45M',
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 9,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Get.to(() => const MusicPlayerScreen());
                              },
                              icon: const Icon(CupertinoIcons.play_arrow_solid, color: Colors.white, size: 16),
                              label: const Text(
                                'Play',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2D3435),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: Icon(CupertinoIcons.shuffle, color: textColor, size: 16),
                              label: Text(
                                'Shuffle',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white,
                                foregroundColor: textColor,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                elevation: 0,
                                side: BorderSide(color: Colors.black.withOpacity(0.05)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black.withOpacity(0.05)),
                              color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.white,
                            ),
                            child: IconButton(
                              icon: Icon(CupertinoIcons.ellipsis, color: textColor, size: 20),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '42 Tracks',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(CupertinoIcons.sort_down, color: subtitleColor, size: 20),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tracks.length,
                  itemBuilder: (context, index) {
                    final track = tracks[index];
                    return MusicTrackTile(
                      index: (index + 1).toString().padLeft(2, '0'),
                      title: track['title'] as String,
                      artist: track['artist'] as String,
                      coverUrl: 'https://picsum.photos/seed/bolly${index + 1}/100/100',
                      duration: track['duration'] as String,
                      isPlaying: track['isPlaying'] == true,
                      onTap: () {
                        Get.to(() => const MusicPlayerScreen());
                      },
                    );
                  },
                ),
                const SizedBox(height: 100), // Space for mini player
              ],
            ),
          ),
          
          // Floating Mini Player
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: GestureDetector(
              onTap: () {
                Get.to(() => const MusicPlayerScreen());
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D3435),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://picsum.photos/seed/bolly4/100/100', // The active track cover
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Garmi (feat. Nora Fatehi)',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'BADSHAH, NEHA KAKKAR',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 8,
                              fontFamily: 'Inter',
                              letterSpacing: 0.5,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(CupertinoIcons.backward_fill, color: Colors.white70, size: 16),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(CupertinoIcons.pause_fill, color: Color(0xFF2D3435), size: 16),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: const Icon(CupertinoIcons.forward_fill, color: Colors.white70, size: 16),
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
