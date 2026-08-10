import 'package:get/get.dart';
import 'package:sphere/data/post/post_repository.dart';
import 'package:sphere/features/app_store/models/post_model.dart';

class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  final postRepository = Get.put(PostRepository());
  
  // Observable lists
  final RxList<PostModel> posts = <PostModel>[].obs;
  final RxBool isLoading = false.obs;

  // Observable sets to track liked, disliked, and saved posts by ID
  final RxSet<String> likedPosts = <String>{}.obs;
  final RxSet<String> dislikedPosts = <String>{}.obs;
  final RxSet<String> savedPosts = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      final fetchedPosts = await postRepository.fetchPosts();
      posts.assignAll(fetchedPosts);
    } catch (e) {
      // Handle error gracefully
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  bool isLiked(String id) => likedPosts.contains(id);
  bool isDisliked(String id) => dislikedPosts.contains(id);
  bool isSaved(String id) => savedPosts.contains(id);

  void toggleLike(String id) {
    if (likedPosts.contains(id)) {
      likedPosts.remove(id);
    } else {
      likedPosts.add(id); 
      dislikedPosts.remove(id); // Mutually exclusive
    }
  }

  void toggleDislike(String id) {
    if (dislikedPosts.contains(id)) {
      dislikedPosts.remove(id);
    } else {
      dislikedPosts.add(id);
      likedPosts.remove(id); // Mutually exclusive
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
