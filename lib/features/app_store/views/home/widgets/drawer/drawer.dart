import 'package:flutter/material.dart';
import '../../../../../../util/constants/image_strings.dart';

class DrawerScreen extends StatelessWidget {
  final bool collapsed;

  const DrawerScreen({super.key, this.collapsed = false});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      width: collapsed ? 80 : 280,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _buildHeader(isDarkMode),
          _buildSectionTitle("Main", collapsed),
          ..._buildNavItems(context, mainNavItems, collapsed),

          _buildSectionTitle("Discover", collapsed),
          ..._buildNavItems(context, discoverItems, collapsed),

          _buildSectionTitle("Library", collapsed),
          ..._buildNavItems(context, libraryItems, collapsed),

          _buildSectionTitle("Subscriptions", collapsed),
          ..._buildChannelItems(context, collapsed),

          _buildSectionTitle("Your Account", collapsed),
          ..._buildNavItems(context, accountItems, collapsed),

          const SizedBox(height: 24),
          if (!collapsed) _buildFooter(context, isDarkMode),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              TImages.appLogo,
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ),
          if (!collapsed) ...[
            const SizedBox(width: 12),
            Text(
              'Sphere',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool collapsed) {
    return collapsed
        ? const SizedBox.shrink()
        : Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  List<Widget> _buildNavItems(
      BuildContext context,
      List<Map<String, dynamic>> items,
      bool collapsed,
      ) {
    return items
        .map(
          (item) => ListTile(
        leading: Icon(item['icon'], size: 22),
        title: collapsed ? null : Text(item['label']),
        onTap: () => Navigator.pushNamed(context, item['route']),
      ),
    )
        .toList();
  }

  List<Widget> _buildChannelItems(BuildContext context, bool collapsed) {
    final List<String> channels = [
      "Tech Insights",
      "Gaming World",
      "Music Vibes",
      "Food Channel",
      "Travel Explorers",
    ];

    return channels.asMap().entries.map((entry) {
      final index = entry.key;
      final label = entry.value;
      return ListTile(
        leading: CircleAvatar(child: Text(label[0])),
        title: collapsed ? null : Text(label),
        onTap: () => Navigator.pushNamed(context, '/profile/channel$index'),
      );
    }).toList();
  }

  Widget _buildFooter(BuildContext context, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("© 2025 Sphere",
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: [
              GestureDetector(
                child: const Text("Terms",
                    style: TextStyle(decoration: TextDecoration.underline)),
                onTap: () => Navigator.pushNamed(context, "/terms"),
              ),
              GestureDetector(
                child: const Text("Privacy",
                    style: TextStyle(decoration: TextDecoration.underline)),
                onTap: () => Navigator.pushNamed(context, "/privacy"),
              ),
              GestureDetector(
                child: const Text("Cookies",
                    style: TextStyle(decoration: TextDecoration.underline)),
                onTap: () => Navigator.pushNamed(context, "/cookies"),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// Navigation data
final List<Map<String, dynamic>> mainNavItems = [
  {'label': 'Home', 'icon': Icons.home, 'route': '/'},
  {'label': 'Reels', 'icon': Icons.video_library, 'route': '/reels'},
  {'label': 'Posts', 'icon': Icons.article, 'route': '/posts'},
  {'label': 'Music', 'icon': Icons.music_note, 'route': '/music'},
  {'label': 'Watch', 'icon': Icons.tv, 'route': '/watch'},
  {'label': 'Live', 'icon': Icons.live_tv, 'route': '/live'},
  {'label': 'Streaming', 'icon': Icons.play_circle_fill, 'route': '/streaming'},
];

final List<Map<String, dynamic>> discoverItems = [
  {'label': 'Friends', 'icon': Icons.group, 'route': '/friends'},
  {'label': 'Messages', 'icon': Icons.message, 'route': '/messages'},
  {'label': 'Random Chat', 'icon': Icons.flash_on, 'route': '/random-chat'},
  {'label': 'Events', 'icon': Icons.event, 'route': '/events'},
  {'label': 'Meetings', 'icon': Icons.business, 'route': '/marketplace'},
  {'label': 'Trending', 'icon': Icons.local_fire_department, 'route': '/trending'},
];

final List<Map<String, dynamic>> libraryItems = [
  {'label': 'History', 'icon': Icons.history, 'route': '/history'},
  {'label': 'Liked', 'icon': Icons.thumb_up, 'route': '/liked'},
  {'label': 'Watch Later', 'icon': Icons.watch_later, 'route': '/watch-later'},
  {'label': 'Saved', 'icon': Icons.bookmark, 'route': '/saved'},
];

final List<Map<String, dynamic>> accountItems = [
  {'label': 'Your Profile', 'icon': Icons.person, 'route': '/profile/me'},
  {'label': 'Notifications', 'icon': Icons.notifications, 'route': '/notifications'},
  {'label': 'Settings', 'icon': Icons.settings, 'route': '/settings'},
  {'label': 'Help', 'icon': Icons.help_outline, 'route': '/help'},
];
