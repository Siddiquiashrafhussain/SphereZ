import 'package:get/get.dart';

class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  // Observable sets to track liked and saved posts by ID
  final RxSet<String> likedPosts = <String>{}.obs;
  final RxSet<String> savedPosts = <String>{}.obs;

  bool isLiked(String id) => likedPosts.contains(id);
  bool isSaved(String id) => savedPosts.contains(id);

  void toggleLike(String id) {
    if (likedPosts.contains(id)) {
      likedPosts.remove(id);
    } else {
      likedPosts.add(id);
    }
  }

  void toggleSave(String id) {
    if (savedPosts.contains(id)) {
      savedPosts.remove(id);
    } else {
      savedPosts.add(id);
    }
  }
}
