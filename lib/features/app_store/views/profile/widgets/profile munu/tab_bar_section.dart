// import 'package:flutter/material.dart';
//
// import '../../profile_screen.dart';
// class TabBarSection extends StatelessWidget {
//   const TabBarSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final List<ContentItem> videoData = List.generate(20,
//           (index) => ContentItem(
//         title: "This Week - Taarak Mehta ka Ooltah Chashmah - Episode ${4269 + index} | 7 Jan 2025 To...",
//         views: "12.5M views",
//         time: "1 hour ago",
//         thumbnailUrl: "assets/images/tacjhdghe.jpeg",
//       ),
//     );
//
//     return DefaultTabController(
//       length: 8,
//       child: Column(
//         children: [
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: TabBar(
//               isScrollable: true,
//               indicatorColor: Colors.blue,
//               labelColor: Theme.of(context).textTheme.bodyLarge!.color,
//               unselectedLabelColor: Colors.grey,
//               tabs: const [
//                 Tab(text: 'Home'),
//                 Tab(text: 'Videos'),
//                 Tab(text: 'Reels'),
//                 Tab(text: 'Live'),
//                 Tab(text: 'Home'),
//                 Tab(text: 'Videos'),
//                 Tab(text: 'Reels'),
//                 Tab(text: 'Live'),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.7,
//             child: TabBarView(
//               children: [
//                 const Center(child: Text('Home Content')),
//                 VideoListView(videos: videoData),
//                 ContentGridView(items: videoData, isReels: true),
//                 const Center(child: Text('Live Content')),
//                 const Center(child: Text('Home Content')),
//                 VideoListView(videos: videoData),
//                 ContentGridView(items: videoData, isReels: true),
//                 const Center(child: Text('Live Content')),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
