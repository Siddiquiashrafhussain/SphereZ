class User {
  final String username;
  final String profileImageUrl;
  final bool isVerified;

  const User({
    required this.username,
    required this.profileImageUrl,
    this.isVerified = false,
  });
}

const User currentUser = User(
  username: 'Marcus Ng',
  profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
);

class Video {
  final String id;
  final User author;
  final String title;
  final String thumbnailUrl;
  final String duration;
  final String? timeAgo;
  final String viewCount;
  final bool isLive;
  final String? watchingCount;
  final String? category;

  const Video({
    required this.id,
    required this.author,
    required this.title,
    required this.thumbnailUrl,
    required this.duration,
    required this.timeAgo,
    required this.viewCount,
    this.isLive = false,
    this.watchingCount,
    this.category,
  });
}

final List<Video> videos = [
  Video(
    id: '1',
    author: const User(username: 'TechDaily', profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
    title: 'The ultimate 2024 minimalist\nworkstation setup guide',
    thumbnailUrl: 'https://picsum.photos/400/220?random=1',
    duration: '12:45',
    timeAgo: '4 hours ago',
    viewCount: '850K',
  ),
  Video(
    id: '2',
    author: const User(username: 'Code With Me', profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150', isVerified: true),
    title: 'Live Coding: Building a Twitter...',
    thumbnailUrl: 'https://picsum.photos/id/11/400/220',
    duration: '',
    timeAgo: '',
    viewCount: '',
    isLive: true,
    watchingCount: '12.5k watching',
    category: 'Music',
  ),
  Video(
    id: '3',
    author: const User(username: 'M_Travels', profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
    title: 'Hidden Gems: Traveling across\nSwitzerland on a budget',
    thumbnailUrl: 'https://picsum.photos/400/220?random=1',
    duration: '08:22',
    timeAgo: '1 day ago',
    viewCount: '1.2M',
  ),
  Video(
    id: '4',
    author: const User(username: 'Alex_Cooks', profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
    title: 'Sourdough Mastery: The only\nrecipe you\'ll ever need',
    thumbnailUrl: 'https://picsum.photos/400/220?random=1',
    duration: '15:10',
    timeAgo: '3 hours ago',
    viewCount: '420K',
  ),
];

final List<Video> suggestedVideos = [];
