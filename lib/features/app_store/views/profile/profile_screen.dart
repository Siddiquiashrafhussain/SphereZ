import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/home/widgets/drawer/drawer.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/header_component.dart';
import 'package:sphere/common/widgets/sliver_app_bar_delegate.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/post_component.dart';

import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/connections_screen.dart';
import 'package:sphere/features/app_store/views/profile/widgets/profile munu/setting_and_activity/setting_and_activity.dart';
import 'package:sphere/features/app_store/views/reel/reel_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> gridImages = [
    'https://picsum.photos/seed/my_nature1/400/400',
    'https://picsum.photos/seed/my_lake1/400/400',
    'https://picsum.photos/seed/my_forest1/400/400',
    'https://picsum.photos/seed/my_mountain1/400/400',
    'https://picsum.photos/seed/my_sunset1/400/400',
    'https://picsum.photos/seed/my_leaves1/400/400',
    'https://picsum.photos/seed/my_bridge1/400/400',
    'https://picsum.photos/seed/my_canyon1/400/400',
    'https://picsum.photos/seed/my_park1/400/400',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      drawer: const DrawerScreen(),
      appBar: HeaderComponent(
        showMenuIcon: true,
        onMenuTap: () {
          Get.to(() => const SettingsAndActivityScreen());
        },
      ),
      body: DefaultTabController(
        length: 5,
        child: NestedScrollView(
          headerSliverBuilder: (_, __) => [
            SliverToBoxAdapter(
              child: _buildProfileHeader(isDark),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: QSliverAppBarDelegate(
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicatorColor: isDark ? Colors.white : Colors.black,
                  indicatorWeight: 2,
                  labelColor: isDark ? Colors.white : Colors.black,
                  unselectedLabelColor: const Color(0xFF64748B),
                  labelStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                  tabs: const [
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.grid_view, size: 18),
                          SizedBox(width: 8),
                          Text('Home'),
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.photo_library_outlined, size: 18),
                          SizedBox(width: 4),
                          Text('Posts'),
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.videocam_outlined, size: 20),
                          SizedBox(width: 8),
                          Text('Videos'),
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.movie_outlined, size: 18),
                          SizedBox(width: 8),
                          Text('Reels'),
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.live_tv_outlined, size: 18),
                          SizedBox(width: 8),
                          Text('Live'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _buildImageGrid(),
              _buildPostsList(),
              _buildVideoList(),
              _buildReelsGrid(),
              _buildLiveVideoList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isDark) {
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final secondaryTextColor = const Color(0xFF64748B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Banner and Avatar
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 192,
              width: double.infinity,
              color: const Color(0xFFE2E8F0),
              child: Image.network(
                'https://picsum.photos/seed/my_cover/800/400',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 16,
              bottom: -48,
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isDark ? const Color(0xFF09090B) : Colors.white,
                    width: 4,
                  ),
                  color: const Color(0xFFE2E8F0),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 56), // Space for overlapping avatar

        // Profile Details
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Alex Rivera',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 24,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.verified,
                    color: Color(0xFF0F6DF0),
                    size: 20,
                  ),
                ],
              ),
              Text(
                '@alex_explorer',
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Digital Nomad & Photographer 📸 | Exploring the\nhidden gems of the world. 🌍',
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              // Stats
              Row(
                children: [
                  _buildStatItem('142', 'POSTS', textColor, secondaryTextColor),
                  const SizedBox(width: 32),
                  _buildStatItem('52.8K', 'FOLLOWERS', textColor, secondaryTextColor, onTap: () {
                    Get.to(() => const ConnectionsScreen(initialIndex: 0));
                  }),
                  const SizedBox(width: 32),
                  _buildStatItem('842', 'FOLLOWING', textColor, secondaryTextColor, onTap: () {
                    Get.to(() => const ConnectionsScreen(initialIndex: 1));
                  }),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String value, String label, Color valueColor, Color labelColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 18,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            height: 1.5,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: labelColor,
            fontSize: 12,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            letterSpacing: 0.6,
          ),
        ),
      ],
      ),
    );
  }

  Widget _buildImageGrid() {
    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(), // Since it's inside NestedScrollView
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 1,
      ),
      itemCount: gridImages.length,
      itemBuilder: (context, index) {
        return Container(
          color: const Color(0xFFE2E8F0),
          child: Image.network(
            gridImages[index],
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  Widget _buildVideoList() {
    final List<Map<String, String>> videos = [
      {
        'title': 'The Future of Spatial Computing: A Deep Dive',
        'author': 'Tech Nexus',
        'views': '452K views',
        'time': '3 days ago',
        'duration': '12:04',
        'image': 'https://picsum.photos/seed/video1/320/192'
      },
      {
        'title': 'Building Next-Gen UIs with Modern CSS',
        'author': 'Frontend Masters',
        'views': '1.2M views',
        'time': '1 week ago',
        'duration': '8:45',
        'image': 'https://picsum.photos/seed/video2/320/192'
      },
      {
        'title': 'Cinematography Masterclass: Lighting Techniques',
        'author': 'Lens Craft',
        'views': '89K views',
        'time': '2 weeks ago',
        'duration': '24:15',
        'image': 'https://picsum.photos/seed/video3/320/192'
      },
      {
        'title': 'The Evolution of Indie Filmmaking',
        'author': 'Reel Talk',
        'views': '210K views',
        'time': '1 month ago',
        'duration': '45:00',
        'image': 'https://picsum.photos/seed/video4/320/192'
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : const Color(0xFF2A3435);
        final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF566162);
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 160,
                height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFFE1EAEB),
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(video['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xCC0B0F0F),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          video['duration']!,
                          style: const TextStyle(
                            color: Color(0xFF9B9D9D),
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            video['title']!,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.more_vert, size: 20, color: secondaryTextColor),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video['author']!,
                      style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            video['views']!,
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Color(0xFFA9B4B5),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            video['time']!,
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildReelsGrid() {
    final List<Map<String, String>> reels = [
      {'image': 'https://picsum.photos/seed/reel1/400/700', 'views': '42.1k'},
      {'image': 'https://picsum.photos/seed/reel2/400/700', 'views': '18.5k'},
      {'image': 'https://picsum.photos/seed/reel3/400/700', 'views': '9.2k'},
      {'image': 'https://picsum.photos/seed/reel4/400/700', 'views': '115k'},
      {'image': 'https://picsum.photos/seed/reel5/400/700', 'views': '3.4k'},
      {'image': 'https://picsum.photos/seed/reel6/400/700', 'views': '22.8k'},
      {'image': 'https://picsum.photos/seed/reel7/400/700', 'views': '1.2M'},
      {'image': 'https://picsum.photos/seed/reel8/400/700', 'views': '854k'},
      {'image': 'https://picsum.photos/seed/reel9/400/700', 'views': '12k'},
    ];

    return GridView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(), // Since it's inside NestedScrollView
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 0.5625, // 9:16 aspect ratio
      ),
      itemCount: reels.length,
      itemBuilder: (context, index) {
        final reel = reels[index];
        return GestureDetector(
          onTap: () => Get.to(() => ReelsScreen(showBackButton: true, initialIndex: index)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                color: const Color(0xFFE2E8F0),
                child: Image.network(
                  reel['image']!,
                  fit: BoxFit.cover,
                ),
              ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 48,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 8,
              bottom: 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    reel['views']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        );
      },
    );
  }

  Widget _buildPostsList() {
    final List<Map<String, dynamic>> posts = [
      {
        'id': 1,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Alex Rivera',
        'username': '@alex_explorer',
        'content':
            'Just visited the most amazing hidden lake today! The reflections were unreal. 🌊✨',
        'views': '12K',
        'likes': '2.4K',
        'shares': '150',
        'comments': '320',
        'media': 'https://picsum.photos/seed/my_hidden_lake/600/400',
        'time': '2h',
      },
      {
        'id': 2,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Alex Rivera',
        'username': '@alex_explorer',
        'content':
            'Editing some new vlog footage. Can\'t wait to share this journey with you all! 🎥💻',
        'views': '8.5K',
        'likes': '1.2K',
        'shares': '45',
        'comments': '128',
        'media': '',
        'time': '5h',
      },
      {
        'id': 3,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Alex Rivera',
        'username': '@alex_explorer',
        'content':
            'Sunrise coffee hits different when you\'re in the mountains. ☕⛰️',
        'views': '25K',
        'likes': '4.8K',
        'shares': '320',
        'comments': '540',
        'media': 'https://picsum.photos/seed/my_mountain_coffee/600/600',
        'time': '1d',
      },
    ];

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: posts.length,
      itemBuilder: (_, i) {
        final post = posts[i];
        return PostComponent(
          profilePic: post['profilePic'],
          name: post['name'],
          username: post['username'],
          time: post['time'],
          content: post['content'],
          mediaUrl: post['media'] == '' ? null : post['media'],
          views: post['views'],
          likes: post['likes'],
          comments: post['comments'],
          shares: post['shares'],
          showFollowButton: false,
        );
      },
    );
  }

  Widget _buildLiveVideoList() {
    final List<Map<String, String>> videos = [
      {
        'title': 'Live: Exploring the Hidden Mountains',
        'author': 'Alex Rivera',
        'viewers': '1.2K watching',
        'image': 'https://picsum.photos/seed/live1/320/192'
      },
      {
        'title': 'Q&A Session - Ask Me Anything!',
        'author': 'Alex Rivera',
        'viewers': '856 watching',
        'image': 'https://picsum.photos/seed/live2/320/192'
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : const Color(0xFF2A3435);
        final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF566162);
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 160,
                height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFFE1EAEB),
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(video['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            video['title']!,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.more_vert, size: 20, color: secondaryTextColor),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video['author']!,
                      style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      video['viewers']!,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
