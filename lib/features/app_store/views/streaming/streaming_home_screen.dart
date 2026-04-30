import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/streaming/widgets/featured_header.dart';
import 'package:sphere/features/app_store/views/streaming/widgets/section_header.dart';
import 'package:sphere/features/app_store/views/streaming/widgets/horizontal_movie_list.dart';
import 'package:sphere/features/app_store/views/streaming/widgets/top_10_list.dart';
import 'package:sphere/features/app_store/views/streaming/movie_details_screen.dart';
import 'package:sphere/features/app_store/views/streaming/show_details_screen.dart';
import 'package:sphere/features/app_store/views/streaming/video_player_screen.dart';
class StreamingHomeScreen extends StatefulWidget {
  const StreamingHomeScreen({super.key});

  @override
  State<StreamingHomeScreen> createState() => _StreamingHomeScreenState();
}

class _StreamingHomeScreenState extends State<StreamingHomeScreen> {
  int _selectedNavIndex = 0;
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  final List<String> _navItems = ['Home', 'Movies', 'TV Shows'];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() => _scrollOffset = _scrollController.offset);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Enforce dark mode for the entire Streaming section
    return Theme(
      data: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF131313),
      ),
      child: Builder(
        builder: (context) {
          final isDark = true;
          final bgColor = const Color(0xFF131313);
          final sectionTitleColor = Colors.white;

          return Scaffold(
            backgroundColor: bgColor,
      body: Stack(
        children: [
          // ─── Scrollable content ──────────────────
          SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── Auto-scrolling hero banner ────────
                FeaturedHeader(
                  items: _bannerItems.map((item) => FeaturedItem(
                    tag: item.tag,
                    title: item.title,
                    description: item.description,
                    playLabel: item.playLabel,
                    imageUrl: item.imageUrl,
                    onPlay: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPlayerScreen()));
                    },
                    onWatchlist: item.onWatchlist,
                  )).toList(),
                ),

                const SizedBox(height: 40),

                // ─── Up Next ───────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SectionHeader( 
                    title: 'Up Next',
                    showSeeAll: true,
                    onSeeAll: () {},
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 226,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    itemCount: _upNextItems.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final item = _upNextItems[index];
                      return UpNextCard(
                        imageUrl: item['image']!,
                        title: item['title']!,
                        subtitle: item['subtitle']!,
                        progress: double.parse(item['progress']!),
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen()));
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // ─── Top 10 Today ──────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SectionHeader(title: 'Top 10 Today'),
                ),
                const SizedBox(height: 20),
                Top10List(
                  items: [
                    Top10Item(
                      imageUrl: 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=400',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen())),
                    ),
                    Top10Item(
                      imageUrl: 'https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=400',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen())),
                    ),
                    Top10Item(
                      imageUrl: 'https://images.unsplash.com/photo-1594909122845-11baa439b7bf?w=400',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen())),
                    ),
                    Top10Item(
                      imageUrl: 'https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=400',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen())),
                    ),
                  ],
                ),

                const SizedBox(height: 48),

                // ─── All Kids & Family ─────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SectionHeader(
                    title: 'All Kids & Family',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    showSeeAll: true,
                    onSeeAll: () {},
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 290,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    itemCount: _kidsItems.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final item = _kidsItems[index];
                      return PosterCard(
                        imageUrl: item['image']!,
                        title: item['title']!,
                        width: 155,
                        imageHeight: 232,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen()));
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // ─── Big-Time Action ───────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    'Big-Time Action',
                    style: TextStyle(
                      color: sectionTitleColor,
                      fontSize: 28,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 400,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    itemCount: _actionItems.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 20),
                    itemBuilder: (context, index) {
                      final item = _actionItems[index];
                      return ActionPosterCard(
                        imageUrl: item['image']!,
                        title: item['title']!,
                        genre: item['genre']!,
                        onTap: () {},
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // ─── Your Next Watch ───────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SectionHeader(
                    title: 'Your Next Watch',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 310,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    itemCount: _nextWatchItems.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final item = _nextWatchItems[index];
                      return PosterCard(
                        imageUrl: item['image']!,
                        title: item['title']!,
                        subtitle: item['subtitle'],
                        width: 155,
                        imageHeight: 240,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieDetailsScreen()));
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // ─── For You ───────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SectionHeader(
                    title: 'For You',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: const [
                      ForYouCard(
                        imageUrl:
                            'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=800',
                        title: 'Steel & Fire',
                        badge: 'TRENDING NOW',
                        qualityBadge: '4K ULTRA HD',
                      ),
                      ForYouCard(
                        imageUrl:
                            'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=800',
                        title: 'The Night Realm',
                        badge: 'NEW EPISODE',
                        qualityBadge: 'DOLBY ATMOS',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 56),

                // ─── New Releases ──────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    'New Releases',
                    style: TextStyle(
                      color: sectionTitleColor,
                      fontSize: 28,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: NewReleaseBanner(
                    imageUrl:
                        'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=800',
                    title: 'The Art of Color',
                    tag: 'ORIGINAL FILM',
                    onPlay: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const VideoPlayerScreen()));
                    },
                  ),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),

          // ─── Glassmorphism Top Nav ───────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildTopNavBar(context),
          ),
        ],
      ),
    );
    },
    ),
    );
  }

  /// Glassmorphism top navigation that darkens/lightens on scroll.
  Widget _buildTopNavBar(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final navOpacity = (_scrollOffset / 200).clamp(0.0, 1.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final navBgColor = isDark 
        ? const Color(0xFF0D0E12).withOpacity(0.92)
        : Colors.white.withOpacity(0.92);
        
    final iconColor = isDark ? Colors.white : Colors.black87;
    final activeTextColor = isDark ? Colors.white : Colors.black87;
    final inactiveTextColor = isDark ? Colors.white.withOpacity(0.50) : Colors.black54;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.only(
            top: topPadding + 10,
            bottom: 14,
            left: 28,
            right: 28,
          ),
          decoration: BoxDecoration(
            color: Color.lerp(
              Colors.transparent,
              navBgColor,
              navOpacity,
            ),
            border: Border(
              bottom: BorderSide(
                color: isDark 
                    ? Colors.white.withOpacity(navOpacity * 0.08)
                    : Colors.black.withOpacity(navOpacity * 0.05),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      CupertinoIcons.back,
                      color: iconColor,
                      size: 22,
                    ),
                  ),
                ),
              ),
              // Nav items
              Row(
                children: List.generate(_navItems.length, (i) {
                  final isActive = i == _selectedNavIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = i),
                    child: Container(
                      padding: EdgeInsets.only(left: i > 0 ? 28 : 0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _navItems[i],
                            style: TextStyle(
                              color: isActive ? activeTextColor : inactiveTextColor,
                              fontSize: 14,
                              fontFamily: 'Inter',
                              fontWeight:
                                  isActive ? FontWeight.w700 : FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: isActive ? 16 : 0,
                            height: 2,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? const Color(0xFFE50914)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              // Search icon
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      CupertinoIcons.search,
                      color: isDark ? Colors.white.withOpacity(0.7) : Colors.black87.withOpacity(0.7),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // DATA
  // ═══════════════════════════════════════════════════════════════════════════

  static final List<FeaturedItem> _bannerItems = [
    const FeaturedItem(
      tag: 'S3 NOW STREAMING',
      title: 'Slow Horses',
      description:
          'A darkly humorous espionage drama following a team of British intelligence agents who serve in a dumping ground department of MI5.',
      playLabel: 'Play S3, E1',
      imageUrl:
          'https://images.unsplash.com/photo-1485846234645-a62644f84728?w=900',
    ),
    const FeaturedItem(
      tag: 'NEW SEASON',
      title: 'The Morning Show',
      description:
          'An inside look at the lives of the people who help America wake up in the morning, exploring the unique challenges faced by the show\'s team.',
      playLabel: 'Play S4, E1',
      imageUrl:
          'https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=900',
    ),
    const FeaturedItem(
      tag: 'PREMIERE',
      title: 'Severance',
      description:
          'Mark leads a team of office workers whose memories have been surgically divided between their work and personal lives.',
      playLabel: 'Play S2, E1',
      imageUrl:
          'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=900',
    ),
    const FeaturedItem(
      tag: 'TRENDING',
      title: 'Foundation',
      description:
          'A complex saga of humans scattered on planets throughout the galaxy all living under the rule of the Galactic Empire.',
      playLabel: 'Play S1, E1',
      imageUrl:
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=900',
    ),
  ];

  static final List<Map<String, String>> _upNextItems = [
    {
      'image':
          'https://images.unsplash.com/photo-1535016120720-40c646be5580?w=400',
      'title': 'Foundation',
      'subtitle': 'S2, E8 · 12m remaining',
      'progress': '0.75',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=400',
      'title': 'The Morning Show',
      'subtitle': 'S3, E4 · 45m remaining',
      'progress': '0.33',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1611419010909-36f29c5e1a1e?w=400',
      'title': 'Severance',
      'subtitle': 'S1, E9 · 15m remaining',
      'progress': '0.66',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=400',
      'title': 'Hijack',
      'subtitle': 'S1, E7 · 52m remaining',
      'progress': '0.25',
    },
  ];

  static final List<Map<String, String>> _kidsItems = [
    {
      'image':
          'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=300',
      'title': 'Wonder Islands',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1596854407944-bf87f6fdd49e?w=300',
      'title': 'The Blue Journey',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=300',
      'title': 'Magic Kitchen',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=300',
      'title': 'Forest Friends',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=300',
      'title': 'Starry Night',
    },
  ];

  static final List<Map<String, String>> _actionItems = [
    {
      'image':
          'https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?w=400',
      'title': 'Velocity',
      'genre': 'Action · Thriller',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=400',
      'title': 'Deep Space',
      'genre': 'Sci-Fi · Action',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=400',
      'title': 'Neon Syndicate',
      'genre': 'Crime · Action',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1547036967-23d11aacaee0?w=400',
      'title': 'Extraction Point',
      'genre': 'War · Action',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1473580044384-7ba9967e16a0?w=400',
      'title': 'Desert Run',
      'genre': 'Action · Racing',
    },
  ];

  static final List<Map<String, String>> _nextWatchItems = [
    {
      'image':
          'https://images.unsplash.com/photo-1534809027769-b00d750a6bac?w=300',
      'title': 'Ascension',
      'subtitle': 'Action · 2024',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1532978379173-523e16f371f2?w=300',
      'title': 'Pale Moon',
      'subtitle': 'Mystery · 2023',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=300',
      'title': 'The Gilded Age',
      'subtitle': 'Drama · Series',
    },
    {
      'image':
          'https://images.unsplash.com/photo-1470770903676-69b98201ea1c?w=300',
      'title': 'Into The Wild',
      'subtitle': 'Documentary · 2024',
    },
  ];
}
