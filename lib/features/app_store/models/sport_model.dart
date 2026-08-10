class SportVideoModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final String sportType;
  final String duration;
  final bool isLive;

  SportVideoModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.sportType,
    required this.duration,
    this.isLive = false,
  });
}

class SportCategoryModel {
  final String id;
  final String name;

  SportCategoryModel({required this.id, required this.name});
}

// Dummy Data
final List<SportCategoryModel> dummySportCategories = [
  SportCategoryModel(id: '1', name: 'Cricket'),
  SportCategoryModel(id: '2', name: 'Football'),
  SportCategoryModel(id: '3', name: 'Tennis'),
  SportCategoryModel(id: '4', name: 'Basketball'),
  SportCategoryModel(id: '5', name: 'Formula 1'),
];

final List<SportVideoModel> dummyFeaturedSports = [
  SportVideoModel(
    id: 'f1',
    title: 'ICC World Cup 2026: IND vs AUS Live',
    thumbnailUrl: 'https://images.unsplash.com/photo-1531415074968-036ba1b575da?q=80&w=1467&auto=format&fit=crop',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    sportType: 'Cricket',
    duration: 'LIVE',
    isLive: true,
  ),
  SportVideoModel(
    id: 'f2',
    title: 'Premier League: Arsenal vs Man City',
    thumbnailUrl: 'https://images.unsplash.com/photo-1518605368461-1e1e1141a4a4?q=80&w=1471&auto=format&fit=crop',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    sportType: 'Football',
    duration: 'LIVE',
    isLive: true,
  ),
];

final List<SportVideoModel> dummyHighlights = [
  SportVideoModel(
    id: 'h1',
    title: 'Kohli\'s Masterclass: 100 off 52 balls',
    thumbnailUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?q=80&w=1605&auto=format&fit=crop',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    sportType: 'Cricket',
    duration: '10:25',
  ),
  SportVideoModel(
    id: 'h2',
    title: 'Messi\'s Top 10 Goals 2025',
    thumbnailUrl: 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?q=80&w=1470&auto=format&fit=crop',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
    sportType: 'Football',
    duration: '08:12',
  ),
  SportVideoModel(
    id: 'h3',
    title: 'Wimbledon Finals Highlights',
    thumbnailUrl: 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?q=80&w=1470&auto=format&fit=crop',
    videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
    sportType: 'Tennis',
    duration: '15:45',
  ),
];
