import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MusicPlayerScreen extends StatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  State<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen> {
  bool isPlaying = true;
  double _currentSliderValue = 45;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDarkMode ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final textColor = isDarkMode ? Colors.white : const Color(0xFF1E1E1E);
    final subtitleColor = isDarkMode ? Colors.white54 : const Color(0xFF757575);
    final controlColor = isDarkMode ? Colors.white : const Color(0xFF4A4A4A);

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
          'Now Playing',
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(CupertinoIcons.ellipsis_vertical, color: textColor, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Album Art
            Center(
              child: Hero(
                tag: 'album_art',
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.85,
                  height: MediaQuery.of(context).size.width * 0.85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    image: const DecorationImage(
                      image: NetworkImage('https://picsum.photos/seed/ephemeral/600/600'),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Song Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ephemeral Echoes',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 22,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w800,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Lumina Collective • Silent Horizons',
                          style: TextStyle(
                            color: subtitleColor,
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(CupertinoIcons.heart, color: textColor, size: 24),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Progress Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: subtitleColor,
                      inactiveTrackColor: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
                      thumbColor: bgColor,
                      trackHeight: 4.0,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0, elevation: 2),
                      overlayShape: const RoundSliderOverlayShape(overlayRadius: 14.0),
                    ),
                    child: Slider(
                      value: _currentSliderValue,
                      max: 100,
                      onChanged: (double value) {
                        setState(() {
                          _currentSliderValue = value;
                        });
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '2:48',
                          style: TextStyle(
                            color: subtitleColor,
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          '4:12',
                          style: TextStyle(
                            color: subtitleColor,
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Playback Controls
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(CupertinoIcons.shuffle, color: controlColor, size: 22),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(CupertinoIcons.backward_end_alt, color: controlColor, size: 24),
                    onPressed: () {},
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: controlColor,
                        boxShadow: [
                          BoxShadow(
                            color: controlColor.withOpacity(0.2),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Icon(
                        isPlaying ? CupertinoIcons.pause : CupertinoIcons.play_arrow,
                        color: bgColor,
                        size: 32,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(CupertinoIcons.forward_end_alt, color: controlColor, size: 24),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(CupertinoIcons.repeat, color: controlColor, size: 22),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Up Next
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Up Next',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'VIEW ALL',
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            _buildUpNextList(context, textColor, subtitleColor, isDarkMode),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildUpNextList(BuildContext context, Color textColor, Color subtitleColor, bool isDarkMode) {
    final upNextTracks = [
      {'title': 'Midnight Resonance', 'artist': 'Solar Winds', 'time': '3:52'},
      {'title': 'Neon Horizon', 'artist': 'Cyber Drift', 'time': '4:15'},
      {'title': 'Pastel Waves', 'artist': 'Velvet Sky', 'time': '3:10'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: upNextTracks.length,
      itemBuilder: (context, index) {
        final track = upNextTracks[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12.0),
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://picsum.photos/seed/upnext${index + 1}/100/100',
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track['title']!,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      track['artist']!,
                      style: TextStyle(
                        color: subtitleColor,
                        fontSize: 10,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                track['time']!,
                style: TextStyle(
                  color: subtitleColor,
                  fontSize: 10,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 16),
              Icon(CupertinoIcons.bars, color: subtitleColor, size: 16),
              const SizedBox(width: 4),
            ],
          ),
        );
      },
    );
  }
}
