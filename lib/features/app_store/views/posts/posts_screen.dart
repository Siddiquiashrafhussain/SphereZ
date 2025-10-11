import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  // Sample backend-like logic
  final List<Map<String, dynamic>> posts = [
    {
      'id': 1,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Squiddini',
      'verified': true,
      'content': "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now.",
      'views':95000,
      'likes':850,
      'shares':5000,
      'comments':4000,
      'liked': false,
      'media': 'assets/images/15429.jpeg',
    },
    {
      'id': 2,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Siddiqui',
      'verified': true,
      'content': "Tina's First Day With The Gada Family | Tapu Sena Special | Taarak Mehta Ka Ooltah Chashmah...",
      'views': 405000,
      'likes': 50,
      'shares': 2,
      'comments': 3002,
      'liked': false,
      'media': 'assets/images/15429.jpeg',
    },
    {
      'id': 3,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Squiddini',
      'verified': true,
      'content': "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now.",
      'views': 95000,
      'likes': 850,
      'shares': 50,
      'comments': 5000,
      'liked': false,
      'media': 'assets/images/15429.jpeg',
    },
    {
      'id': 4,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Squiddini',
      'verified': true,
      'content': "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now.",
      'views': 95000,
      'likes': 850,
      'shares': 50,
      'comments': 500,
      'liked': false,
      'media': 'assets/images/15429.jpeg',
    },
    {
      'id': 5,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Squiddini',
      'verified': true,
      'content': "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now.",
      'views': 95000,
      'likes': 850,
      'shares': 50,
      'comments': 500,
      'liked': false,
      // 'media': 'assets/images/15429.jpeg',
    },
    {
      'id': 6,
      'profilePic': 'https://via.placeholder.com/150',
      'username': 'Squiddini',
      'verified': true,
      'content': "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now."
          "If you're living in LA and safe, please share footage of what you're seeing in the comments here. Think it would be good to have a single, easy thread to read, to help people understand how bad it is right now.",
      'views': 95000,
      'likes': 850,
      'shares': 50,
      'comments': 500,
      'liked': false,
      'media': '',
    },
  ];

  void toggleLike(int postId) {
    setState(() {
      final post = posts.firstWhere((post) => post['id'] == postId);
      if (post['liked']) {
        post['likes']--;
      } else {
        post['likes']++;
      }
      post['liked'] = !post['liked'];
    });
  }

  String formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}m';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    } else {
      return '$number';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLogoAndTitle(),
            _buildRightSideIcons(isDarkMode),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 0.0),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPostHeader(post),
                    const SizedBox(height: 10),
                    Text(
                      post['content'],
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    if (post['media'] != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: post['media'].startsWith('http')
                            ? Image.network(
                          post['media'],
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        )
                            : Image.asset(
                          post['media'],
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${formatNumber(post['views'])} views',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        Row(
                          children: [
                            _buildIconWithText(
                              icon: post['liked'] ? Icons.favorite :
                              Icons.favorite_border,
                              text: formatNumber(post['likes']),
                              onTap: () => toggleLike(post['id']),
                            ),
                            const SizedBox(width: 8),
                            _buildIconWithText(
                              icon: Icons.repeat,
                              text: 'Repost',
                              onTap: () => debugPrint('Repost clicked!'),
                            ),
                            const SizedBox(width: 8),
                            _buildIconWithText(
                              icon: Icons.share,
                              text: formatNumber(post['shares']),
                              onTap: () => debugPrint('Share clicked!'),
                            ),
                            const SizedBox(width: 8),
                            _buildIconWithText(
                              icon: Icons.comment,
                              text: formatNumber(post['comments']),
                              onTap: () => debugPrint('Comment clicked!'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPostHeader(Map<String, dynamic> post) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(post['profilePic']),
          radius: 24,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    post['username'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (post['verified'])
                    const Icon(
                      Icons.verified,
                      color: Colors.blue,
                      size: 16,
                    ),
                  const SizedBox(width: 16),
                  const Text(
                    'Follow',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Text(
                '4d ago',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const Icon(Icons.more_vert),
      ],
    );
  }

  Widget _buildIconWithText({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildLogoAndTitle() {
    return Row(
      children: [
        ClipOval(
          child: Image.asset(
            'assets/logos/Pink Cross Icon Band Logo (1).png',
            height: 40,
            width: 40,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'Sphere',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildRightSideIcons(bool isDarkMode) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.search,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.notifications,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.add_circle,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}

void main() {
  runApp(
    GetMaterialApp(
      theme: ThemeData.light(), // Light theme
      darkTheme: ThemeData.dark(), // Dark theme
      themeMode: ThemeMode.system, // Automatically switches between light/dark
      home: const PostsScreen(),
    ),
  );
}
