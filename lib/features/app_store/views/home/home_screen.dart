import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/home/widgets/drawer/drawer.dart';
import 'package:sphere/features/app_store/views/home/widgets/story_items.dart';
import 'package:sphere/features/app_store/views/videos/widgets/watch_video_card.dart';
import '../videos/data.dart';
import '../videos/video_card.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/header_component.dart';
import 'package:sphere/common/widgets/sliver_app_bar_delegate.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';

import 'package:sphere/features/app_store/views/home/widgets/component/video_component.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/post_component.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/live_video_component.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/reels_component.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/image_post_component.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/features/app_store/controllers/post_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDarkMode = false;
  
  final feedController = Get.put(FeedController());
  final postController = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    isDarkMode = THelperFunctions.isDarkMode(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const DrawerScreen(),
      appBar: const HeaderComponent(),
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (_, __) => [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 0.0),
                child: StoryScreen(),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: QSliverAppBarDelegate(
                TabBar(
                  indicatorColor: isDarkMode ? SColors.white : SColors.black,
                  labelColor: isDarkMode ? SColors.white : SColors.black,
                  unselectedLabelColor: SColors.grey,
                  tabs: const [
                    Tab(text: 'For You'),
                    Tab(text: 'Following'),
                    Tab(text: 'Trending'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _buildFeedList(),
              _buildFeedList(),
              _buildFeedList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedList() {
    return Obx(() {
      if (feedController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      
      // Get user-created text and image posts from PostController
      final userNonVideoPosts = postController.posts
          .where((p) => p['isVideo'] != true)
          .map((post) {
        if (post['isInstagramStyle'] == true) {
          return ImagePostComponent(
            id: post['id'].toString(),
            isVideo: post['isVideo'] ?? false,
            profilePic: post['profilePic'],
            name: post['name'],
            username: post['username'],
            time: post['time'],
            content: post['content'],
            mediaUrl: (post['media'] == null || post['media'] == '') ? null : post['media'],
            isLocalMedia: post['isLocalMedia'] ?? false,
            likes: post['likes']?.toString() ?? '0',
            comments: post['comments']?.toString() ?? '0',
          ) as Widget;
        } else {
          return PostComponent(
            id: post['id'].toString(),
            profilePic: post['profilePic'],
            name: post['name'],
            username: post['username'],
            time: post['time'],
            content: post['content'],
            mediaUrl: (post['media'] == null || post['media'] == '') ? null : post['media'],
            isLocalMedia: post['isLocalMedia'] ?? false,
            isVideo: post['isVideo'] ?? false,
            views: post['views']?.toString() ?? '0',
            likes: post['likes']?.toString() ?? '0',
            comments: post['comments']?.toString() ?? '0',
            shares: post['shares']?.toString() ?? '0',
          ) as Widget;
        }
      }).toList();

      final userVideoPosts = postController.posts
          .where((p) => p['isVideo'] == true)
          .map((post) {
        return WatchVideoCard(
          thumbnailUrl: post['media'] != null && post['media'] != '' ? post['media'] : 'https://images.unsplash.com/photo-1611162617474-5b21e879e113',
          duration: post['duration'] ?? '0:00',
          profileUrl: post['profilePic'] ?? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          creatorName: post['name'] ?? 'Current User',
          isVerified: false,
          title: post['title'] ?? 'Untitled Video',
          statsText: '${post['views'] ?? '0'} views • ${post['time'] ?? 'Just now'}',
        );
      }).toList();
      
      final dynamicPosts = feedController.posts.map((post) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: PostComponent(
            id: post.id,
            profilePic: (post.authorAvatar != null && post.authorAvatar!.isNotEmpty) ? post.authorAvatar! : 'https://api.dicebear.com/7.x/avataaars/png?seed=${post.authorName}',
            name: post.authorName ?? 'Unknown User',
            username: '@${(post.authorName ?? 'user').replaceAll(" ", "").toLowerCase()}',
            time: 'Just now', // Can use timeago library to format post.createdAt
            content: post.content,
            mediaUrl: post.mediaUrls.isNotEmpty ? post.mediaUrls.first : null,
            views: '0',
            likes: post.likesCount.toString(),
            comments: post.commentsCount.toString(),
            shares: '0',
          ),
        );
      }).toList();

      List<Widget> combinedFeed = [];
      
      // Put user-created posts at the very top
      combinedFeed.addAll(userVideoPosts);
      combinedFeed.addAll(userNonVideoPosts);
      
      List<Widget> staticComponents = [
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ImagePostComponent(
            profilePic: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
            name: 'Photography Daily',
            username: '@photo_daily',
            time: '2h',
            content: 'Just captured this amazing sunset! 🌅',
            mediaUrl: 'https://picsum.photos/800/1000?random=11',
            likes: '4,521',
            comments: '128',
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        VideoComponent(video: videos[0]),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ImagePostComponent(
            profilePic: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
            name: 'Travel Vibes',
            username: '@traveler',
            time: '5h',
            content: 'Wandering through the streets of Kyoto. Unforgettable experience 🇯🇵',
            mediaUrl: 'https://picsum.photos/800/1000?random=12',
            likes: '12.4K',
            comments: '342',
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        LiveVideoComponent(video: videos[1]),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        VideoComponent(video: videos[2]),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ImagePostComponent(
            profilePic: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
            name: 'Foodie Heaven',
            username: '@food_heaven',
            time: '8h',
            content: 'The perfect homemade pasta doesn\'t exis- 🍝',
            mediaUrl: 'https://picsum.photos/800/1000?random=13',
            likes: '8,992',
            comments: '89',
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        LiveVideoComponent(video: videos[1]),
        VideoComponent(video: videos[3]),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        VideoComponent(video: videos[0]),
        LiveVideoComponent(video: videos[1]),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        VideoComponent(video: videos[2]),
      ];
      
      // Make it even longer by repeating it once
      staticComponents = [...staticComponents, ...staticComponents];
      
      // Interleave dynamic posts with static components for a "mixed" feed
      int maxLength = dynamicPosts.length > staticComponents.length 
          ? dynamicPosts.length 
          : staticComponents.length;
          
      for (int i = 0; i < maxLength; i++) {
        if (i < dynamicPosts.length) combinedFeed.add(dynamicPosts[i]);
        if (i < staticComponents.length) combinedFeed.add(staticComponents[i]);
      }

      return ListView(
        padding: EdgeInsets.zero,
        children: combinedFeed,
      );
    });
  }

  Widget _buildFeed() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return VideoCard(video: video);
      },
    );
  }
}
