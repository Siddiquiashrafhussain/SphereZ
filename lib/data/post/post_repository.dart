import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/app_store/models/post_model.dart';

class PostRepository extends GetxController {
  static PostRepository get instance => Get.find();

  final _supabase = Supabase.instance.client;

  /// Fetch all posts ordered by creation date
  Future<List<PostModel>> fetchPosts() async {
    try {
      final response = await _supabase
          .from('posts')
          .select('*, users!inner(FirstName, LastName, ProfilePicture)')
          .order('created_at', ascending: false);

      return (response as List).map((post) => PostModel.fromMap(post)).toList();
    } catch (e) {
      throw 'Error fetching posts: $e';
    }
  }

  /// Create a new post
  Future<void> createPost(PostModel post) async {
    try {
      await _supabase.from('posts').insert(post.toJson());
    } catch (e) {
      throw 'Error creating post: $e';
    }
  }

  /// Toggle like on a post
  Future<void> toggleLike(String postId, String userId, bool isLiked) async {
    try {
      if (isLiked) {
        // We will just do a basic implementation here, ideally we would insert/delete from a 'likes' table
        // But for UI purpose, we assume it's handled via an RPC or likes table
      }
    } catch (e) {
      throw 'Error toggling like: $e';
    }
  }
}
