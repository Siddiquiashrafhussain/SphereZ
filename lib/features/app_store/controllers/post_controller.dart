import 'package:get/get.dart';

class PostController extends GetxController {
  static PostController get instance => Get.find();

  final RxList<Map<String, dynamic>> posts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with mock posts
    posts.assignAll([
      {
        'id': 1,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Tech Insights',
        'username': '@techinsights12',
        'content': 'India-based YouTube channel has become the world’s most-watched AI slop channel, with over 2.07 billion views.',
        'views': '95K',
        'likes': '50K',
        'shares': '5K',
        'comments': '85K',
        'media': 'https://picsum.photos/seed/ai_news/600/337',
        'time': '50m',
      },
      {
        'id': 2,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Design Daily',
        'username': '@ui_ux_daily',
        'content': 'Just wrapped up a new concept for a minimal banking app. Clean lines and subtle gradients are the way to go! Thoughts? 🎨💳',
        'views': '12.4K',
        'likes': '2.1K',
        'shares': '142',
        'comments': '320',
        'media': 'https://picsum.photos/seed/ui_design/600/600',
        'time': '2h',
      },
      {
        'id': 3,
        'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'name': 'Code With Chris',
        'username': '@cwchris',
        'content': 'Pro tip: When using Flutter, always try to use const constructors wherever possible. It significantly reduces memory usage and improves rendering performance. #FlutterDev #Dart',
        'views': '45K',
        'likes': '8.2K',
        'shares': '1.1K',
        'comments': '420',
        'media': '',
        'time': '5h',
      },
    ]);
  }

  void addPost(String content, String? mediaPath, {bool isVideo = false, String title = '', String duration = '', bool isInstagramStyle = false}) {
    final newPost = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'profilePic': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150', // Dummy profile pic
      'name': 'Current User', // You can replace this with actual user data
      'username': '@currentuser',
      'content': content,
      'title': title,
      'duration': duration,
      'views': '0',
      'likes': '0',
      'shares': '0',
      'comments': '0',
      'media': mediaPath ?? '',
      'isLocalMedia': mediaPath != null && mediaPath.isNotEmpty,
      'isVideo': isVideo,
      'isInstagramStyle': isInstagramStyle,
      'time': 'Just now',
    };
    
    posts.insert(0, newPost);
  }
}
