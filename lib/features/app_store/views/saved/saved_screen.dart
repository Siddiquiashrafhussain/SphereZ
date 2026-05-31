import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sphere/common/widgets/sliver_app_bar_delegate.dart';
import 'package:sphere/util/constants/colors.dart';

import 'package:sphere/features/app_store/views/videos/data.dart';
import 'package:sphere/features/app_store/views/videos/video_card.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/post_component.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/reels_component.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF09090B) : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF09090B) : Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
        title: Text(
          'Saved',
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (_, __) => [
            SliverPersistentHeader(
              pinned: true,
              delegate: QSliverAppBarDelegate(
                TabBar(
                  indicatorColor: isDarkMode ? SColors.white : SColors.black,
                  labelColor: isDarkMode ? SColors.white : SColors.black,
                  unselectedLabelColor: SColors.grey,
                  tabs: const [
                    Tab(text: 'All'),
                    Tab(text: 'Posts'),
                    Tab(text: 'Videos'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _buildAllFeed(),
              _buildPostsFeed(),
              _buildVideosFeed(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAllFeed() {
    return ListView(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: VideoCard(video: videos[0]),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: VideoCard(video: videos[2]),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildPostsFeed() {
    return ListView(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      children: const [
        Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(
            name: 'Jane Doe',
            username: '@janedoe',
            content: 'Just discovered an amazing new feature in Flutter!',
            views: '5.2K',
            likes: '800',
            comments: '120',
          ),
        ),
        SizedBox(height: 24),
      ],
    );
  }

  Widget _buildVideosFeed() {
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return VideoCard(video: video);
      },
    );
  }
}
