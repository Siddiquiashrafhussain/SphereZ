import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/streaming/video_player_screen.dart';

class ShowDetailsScreen extends StatelessWidget {
  const ShowDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF131313),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: const Icon(CupertinoIcons.back, color: Colors.white, size: 20),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          actions: [
            IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(CupertinoIcons.search, color: Colors.white, size: 20),
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroHeader(context),
              const SizedBox(height: 32),
              _buildEpisodesSection(context),
              const SizedBox(height: 48),
              _buildTrailersSection(),
              const SizedBox(height: 48),
              _buildCastAndCrew(),
              const SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroHeader(BuildContext context) {
    return SizedBox(
      height: 440,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=900',
            fit: BoxFit.cover,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF131313).withOpacity(0.0),
                  const Color(0xFF131313).withOpacity(0.4),
                  const Color(0xFF131313),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 28,
            right: 28,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hijack',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 64,
                    fontFamily: 'Liberation Serif',
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'When Flight KA29 is hijacked during a seven-hour journey from Dubai to London, Sam Nelson—an accomplished corporate negotiator—tries using his professional skills to save everyone on board.',
                  style: TextStyle(
                    color: Color(0xFFC4C7C8),
                    fontSize: 16,
                    fontFamily: 'Liberation Serif',
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _buildBadge('TV-MA'),
                    const SizedBox(width: 16),
                    _buildMetaText('TV Show'),
                    const SizedBox(width: 16),
                    _buildMetaText('Thriller'),
                    const SizedBox(width: 16),
                    _buildMetaText('Drama'),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPlayerScreen()));
                      },
                      child: Container(
                        height: 55,
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.play_arrow, color: Color(0xFF2F3131), size: 28),
                            const SizedBox(width: 8),
                            const Text(
                              'Play Ep 1',
                              style: TextStyle(
                                color: Color(0xFF2F3131),
                                fontSize: 24,
                                fontFamily: 'Liberation Serif',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      height: 55,
                      width: 55,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2A2A2A),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(CupertinoIcons.add, color: Colors.white, size: 24),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }

  Widget _buildMetaText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFFC4C7C8),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
      ),
    );
  }

  Widget _buildEpisodesSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Season 1',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontFamily: 'Liberation Serif',
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: const [
                  Text(
                    '7 Episodes',
                    style: TextStyle(
                      color: Color(0xFFAAC7FF),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.6,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Color(0xFFAAC7FF), size: 20),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildEpisodeCard(
            context,
            '1. Final Call',
            'Sam Nelson gets on a flight to London to win back his ex-wife, but something feels wrong onboard.',
            '48m',
            'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?w=400',
          ),
          const SizedBox(height: 16),
          _buildEpisodeCard(
            context,
            '2. 3 Degrees',
            'Realizing the hijackers\' plan, Sam attempts to send a message to the ground before they lose signal.',
            '44m',
            'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400',
          ),
        ],
      ),
    );
  }

  Widget _buildEpisodeCard(BuildContext context, String title, String desc, String duration, String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1B1B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 183,
              height: 103,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPlayerScreen()));
                },
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(imageUrl, fit: BoxFit.cover),
                    Container(color: Colors.black.withOpacity(0.2)),
                    const Center(
                      child: Icon(Icons.play_circle_fill, color: Colors.white, size: 36),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontFamily: 'Liberation Serif',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFC4C7C8),
                    fontSize: 16,
                    fontFamily: 'Liberation Serif',
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  duration,
                  style: const TextStyle(
                    color: Color(0xFFC4C7C8),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrailersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            'Trailers',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontFamily: 'Inika',
            ),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 270,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 28),
            children: [
              _buildTrailerCard('Evacuate: Season 2', 'https://images.unsplash.com/photo-1544928147-79a2dbc1f389?w=400'),
              const SizedBox(width: 24),
              _buildTrailerCard('Depart: Season 2 Teaser', 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrailerCard(String title, String imageUrl) {
    return SizedBox(
      width: 400,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 225,
            decoration: BoxDecoration(
              color: const Color(0xFF353534),
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: const Icon(Icons.play_arrow, color: Colors.white, size: 28),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCastAndCrew() {
    final cast = [
      {'name': 'Idris Elba', 'role': 'Sam Nelson', 'img': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200'},
      {'name': 'Toby Jones', 'role': 'Actor', 'img': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200'},
      {'name': 'Max Beesley', 'role': 'Actor', 'img': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200'},
      {'name': 'Archie Panjabi', 'role': 'Actor', 'img': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200'},
      {'name': 'Eve Myles', 'role': 'Actor', 'img': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            'Cast & Crew',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 28),
            itemCount: cast.length,
            separatorBuilder: (_, __) => const SizedBox(width: 24),
            itemBuilder: (context, index) {
              final c = cast[index];
              return Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundImage: NetworkImage(c['img']!),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    c['name']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c['role']!,
                    style: const TextStyle(
                      color: Color(0xFFC4C7C8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
