import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/home/widgets/drawer/drawer.dart';
import 'package:sphere/features/app_store/views/home/widgets/story_items.dart';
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isDarkMode = false;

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
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: LiveVideoComponent(video: videos[1]),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: VideoComponent(video: videos[0]),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: ReelsComponent(),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: VideoComponent(video: videos[2]),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: LiveVideoComponent(video: videos[1]),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: PostComponent(),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: VideoComponent(video: videos[3]),
        ),
      ],
    );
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
