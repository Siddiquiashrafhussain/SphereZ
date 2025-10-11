import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/profile/widgets/profile%20munu/setting_and_activity/setting_and_activity.dart';

import '../../../../app.dart';

// Model classes
class Video {
  final String thumbnailUrl;
  final String title;
  final String views;
  final String timestamp;

  Video({required this.thumbnailUrl, required this.title, required this.views, required this.timestamp});
}

class ShortVideo {
  final String thumbnailUrl;
  final String views;

  ShortVideo({required this.thumbnailUrl, required this.views});
}

void main() {
  runApp(App());
}


class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);

  // Mock data
  final List<Video> videos = [
    Video(
        thumbnailUrl: 'https://youtu.be/-2RAq5o5pwc?si=JDlhqH0Uqc4dJJFT',
        title: 'Exploring Flutter Widgets',
        views: '1.2M views',
        timestamp: '2 days ago'),
    Video(
        thumbnailUrl: 'https://picsum.photos/400/225?image=20',
        title: 'Building a Chat App UI',
        views: '980K views',
        timestamp: '1 week ago'),
    Video(
        thumbnailUrl: 'https://picsum.photos/400/225?image=30',
        title: 'State Management with GetX',
        views: '500K views',
        timestamp: '3 weeks ago'),
  ];

  final List<ShortVideo> shorts = [
    ShortVideo(
        thumbnailUrl: 'https://youtu.be/-2RAq5o5pwc?si=JDlhqH0Uqc4dJJFT',
        views: '10K'),
    ShortVideo(
        thumbnailUrl: 'https://picsum.photos/200/300?image=50',
        views: '8.5K'),
    ShortVideo(
        thumbnailUrl: 'https://picsum.photos/200/300?image=60',
        views: '12K'),
    ShortVideo(
        thumbnailUrl: 'https://picsum.photos/200/300?image=70',
        views: '15K'),
    ShortVideo(
        thumbnailUrl: 'https://picsum.photos/200/300?image=80',
        views: '20K'),
    ShortVideo(
        thumbnailUrl: 'https://picsum.photos/200/300?image=90',
        views: '3.4K'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(''),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Search action
            },
          ),
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Notifications action
            },
          ),
          IconButton(
            icon: Icon(Icons.chat),
            onPressed: () {
              // Chat action
            },
          ),
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              // Navigate to Settings and Activity
              Get.to(() => SettingsAndActivityScreen());
            },
          ),
        ],
      ),
      body: DefaultTabController(
        length: 4,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              // Banner
              SliverToBoxAdapter(
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.deepPurple, Colors.purpleAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Banner Area',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ),
              // Profile Info
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar and name
                      Row(
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundImage: NetworkImage(
                                    'https://picsum.photos/100?image=100'),
                              ),
                              Positioned(
                                bottom:0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: Icon(
                                    Icons.check_circle,
                                    color: Colors.blueAccent,
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'John Doe',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(Icons.check_circle,
                                        color: Colors.blueAccent, size: 20),
                                  ],
                                ),
                                Text(
                                  '@john_doe',
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Bio
                      Text(
                        'Flutter enthusiast, blogger, and tech YouTuber. Building beautiful UIs.',
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 8),
                      // Additional info
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            'San Francisco, CA',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          SizedBox(width: 16),
                          Icon(Icons.link, size: 16, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            'www.johndoe.com',
                            style: TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.calendar_today,
                              size: 16, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            'Joined January 2020',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Followers and Following
                      Row(
                        children: [
                          Text('10.5K ', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Followers'),
                          SizedBox(width: 16),
                          Text('500 ', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Following'),
                          SizedBox(width: 16),
                          Text('35 ', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Posts'),
                        ],
                      ),

                    ],
                  ),
                ),
              ),
              // Tab Bar
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverAppBarDelegate(
                  TabBar(
                    labelColor: Theme.of(context).textTheme.bodyLarge!.color,
                    unselectedLabelColor: Theme.of(context).textTheme.bodySmall!.color,
                    indicatorColor: Colors.blue,
                    tabs: [
                      Tab(text: 'Videos'),
                      Tab(text: 'Shorts'),
                      Tab(text: 'Playlists'),
                      Tab(text: 'Saved'),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              // Videos Tab
              ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: videos.length,
                itemBuilder: (context, index) {
                  final video = videos[index];
                  return GestureDetector(
                    onTap: () {
                      // Navigate to video detail (not implemented)
                      Get.to(() => VideoDetailScreen(video: video));
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AspectRatio(
                            aspectRatio: 16 / 9,
                            child: Image.network(
                              video.thumbnailUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            video.title,
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '${video.views} • ${video.timestamp}',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              // Shorts Tab
              GridView.builder(
                padding: EdgeInsets.all(16),
                itemCount: shorts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 9 / 16,
                ),
                itemBuilder: (context, index) {
                  final short = shorts[index];
                  return GestureDetector(
                    onTap: () {
                      // Navigate to short video detail (not implemented)
                    },
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(short.thumbnailUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 4,
                          left: 4,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.remove_red_eye,
                                    color: Colors.white, size: 12),
                                SizedBox(width: 4),
                                Text(
                                  short.views,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              // Playlists Tab (Empty State)
              ListView(
                padding: EdgeInsets.all(16),
                children: [
                  Center(
                    child: Text(
                      'No playlists yet.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              // Saved Tab (Empty State)
              ListView(
                padding: EdgeInsets.all(16),
                children: [
                  Center(
                    child: Text(
                      'No saved videos.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// SliverPersistentHeaderDelegate for the TabBar
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}



class VideoDetailScreen extends StatelessWidget {
  final Video video;
  VideoDetailScreen({required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(video.title),
      ),
      body: Center(
        child: Text(
          'Video Detail Page\n${video.title}',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}