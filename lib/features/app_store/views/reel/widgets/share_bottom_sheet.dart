import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class ShareBottomSheet extends StatelessWidget {
  final String videoUrl;

  const ShareBottomSheet({super.key, required this.videoUrl});

  @override
  Widget build(BuildContext context) {
    // Dummy friends list
    final List<Map<String, String>> friends = [
      {'name': 'Alex', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
      {'name': 'Sarah', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
      {'name': 'Mike', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
      {'name': 'Emma', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
      {'name': 'John', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
      {'name': 'Lisa', 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),

          // Friends Horizontal List
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: friends.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(friends[index]['avatar']!),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.send, color: Colors.white, size: 12),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        friends[index]['name']!,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          const Divider(color: Colors.white24, height: 24),

          // Share Actions Horizontal List
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                _buildActionItem(
                  context,
                  icon: Icons.copy,
                  label: 'Copy link',
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: videoUrl));
                    if (context.mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Link copied to clipboard')),
                      );
                    }
                  },
                ),
                _buildActionItem(
                  context,
                  icon: Icons.share,
                  label: 'Share to...',
                  onTap: () async {
                    Navigator.pop(context);
                    await Share.share('Check out this awesome reel on Spherez! $videoUrl');
                  },
                ),
                _buildActionItem(
                  context,
                  icon: Icons.message,
                  label: 'SMS',
                  onTap: () async {
                    Navigator.pop(context);
                    await Share.share('Check out this awesome reel on Spherez! $videoUrl');
                  },
                ),
                _buildActionItem(
                  context,
                  icon: Icons.bookmark_border,
                  label: 'Save',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Reel saved')),
                    );
                  },
                ),
                _buildActionItem(
                  context,
                  icon: Icons.report_problem_outlined,
                  label: 'Report',
                  onTap: () {
                    Navigator.pop(context);
                    // Report logic
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
