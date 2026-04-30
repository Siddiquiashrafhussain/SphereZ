import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/home/widgets/drawer/drawer.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/header_component.dart';
import 'package:sphere/common/widgets/sliver_app_bar_delegate.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/features/app_store/views/home/widgets/component/post_component.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final List<Map<String, dynamic>> posts = [
    {
      'id': 1,
      'profilePic': 'https://i.pravatar.cc/150?img=3',
      'name': 'Tech Insights',
      'username': '@techinsights12',
      'content':
          'India-based YouTube channel has become the world’s most-watched AI slop channel, with over 2.07 billion views.',
      'views': '95K',
      'likes': '50K',
      'shares': '5K',
      'comments': '85K',
      'media': 'https://picsum.photos/seed/ai_news/600/337',
      'time': '50m',
    },
    {
      'id': 2,
      'profilePic': 'https://i.pravatar.cc/150?img=5',
      'name': 'Design Daily',
      'username': '@ui_ux_daily',
      'content':
          'Just wrapped up a new concept for a minimal banking app. Clean lines and subtle gradients are the way to go! Thoughts? 🎨💳',
      'views': '12.4K',
      'likes': '2.1K',
      'shares': '142',
      'comments': '320',
      'media': 'https://picsum.photos/seed/ui_design/600/600',
      'time': '2h',
    },
    {
      'id': 3,
      'profilePic': 'https://i.pravatar.cc/150?img=8',
      'name': 'Code With Chris',
      'username': '@cwchris',
      'content':
          'Pro tip: When using Flutter, always try to use const constructors wherever possible. It significantly reduces memory usage and improves rendering performance. #FlutterDev #Dart',
      'views': '45K',
      'likes': '8.2K',
      'shares': '1.1K',
      'comments': '420',
      'media': '',
      'time': '5h',
    },
  ];

  String formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      drawer: const DrawerScreen(),
      appBar: const HeaderComponent(),
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder:
              (_, __) => [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: QSliverAppBarDelegate(
                    TabBar(
                      indicatorColor: isDark ? SColors.white : SColors.black,
                      labelColor: isDark ? SColors.white : SColors.black,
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
          body: TabBarView(children: [_postList(), _postList(), _postList()]),
        ),
      ),
    );
  }

  Widget _postList() {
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
        );
      },
    );
  }

  Widget _header(Map<String, dynamic> post) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage(post['profilePic']),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    post['username'],
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (post['verified'])
                    const Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: Icon(
                        Icons.verified,
                        color: Colors.green,
                        size: 14,
                      ),
                    ),
                ],
              ),
              Text(
                post['handle'],
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),

        /// Follow Button (Outlined)
        FollowButton(
          borderRadius: 20.0,
          customFollowWidget: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black),
            ),
            child: const Text(
              'Follow',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.more_horiz),
      ],
    );
  }

  Widget _action(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const PostsScreen(),
    ),
  );
}
