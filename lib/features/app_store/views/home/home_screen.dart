import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/home/widgets/drawer/drawer.dart';
import 'package:sphere/features/app_store/views/home/widgets/story_items.dart';

import '../videos/data.dart';
import '../videos/video_card.dart';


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
    isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      key: _scaffoldKey,

      /// Drawer
      drawer: const DrawerScreen(),

      /// AppBar
      appBar: _buildAppBar(),

      /// Body
      body: CustomScrollView(
        slivers: [
          /// Story Section
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: StoryScreen(),
            ),
          ),

          /// Video List Section
          // SliverPadding(
          //   padding: const EdgeInsets.only(bottom: 60.0),
          //   sliver: SliverList(
          //     delegate: SliverChildBuilderDelegate(
          //           (context, index) {
          //         final video = videos[index];
          //         return VideoCard(video: video);
          //       },
          //       childCount: videos.length, // Number of videos in data
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogoAndTitle(), // Logo and title with sidebar toggle
          _buildRightSideIcons(), // Right-side icons
        ],
      ),
    );
  }

  Widget _buildLogoAndTitle() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            _scaffoldKey.currentState?.openDrawer();
          },
          child: ClipOval(
            child: Image.asset(
              'assets/logos/Pink Cross Icon Band Logo (1).png',
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Text('Sphere',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildRightSideIcons() {
    return Row(
      children: [
        IconButton(
          icon: Image.asset(
            'assets/icons/search-interface-symbol.png',
            height: 24,
            width: 24,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Image.asset(
            'assets/icons/bell (1).png',
            height: 24,
            width: 24,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Image.asset(
            'assets/icons/chat.png',
            height: 24,
            width: 24,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
