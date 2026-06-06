class PostModel {
  final String id;
  final String userId;
  final String content;
  final List<String> mediaUrls;
  final int likesCount;
  final int commentsCount;
  final DateTime createdAt;
  
  // Transient/joined fields
  final String? authorName;
  final String? authorAvatar;

  PostModel({
    required this.id,
    required this.userId,
    required this.content,
    required this.mediaUrls,
    required this.likesCount,
    required this.commentsCount,
    required this.createdAt,
    this.authorName,
    this.authorAvatar,
  });

  factory PostModel.fromMap(Map<String, dynamic> data) {
    return PostModel(
      id: data['id'] ?? '',
      userId: data['user_id'] ?? '',
      content: data['content'] ?? '',
      mediaUrls: List<String>.from(data['media_urls'] ?? []),
      likesCount: data['likes_count'] ?? 0,
      commentsCount: data['comments_count'] ?? 0,
      createdAt: data['created_at'] != null ? DateTime.parse(data['created_at']) : DateTime.now(),
      authorName: data['users']?['FirstName'] ?? 'Unknown User',
      authorAvatar: data['users']?['ProfilePicture'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'content': content,
      'media_urls': mediaUrls,
    };
  }
}
