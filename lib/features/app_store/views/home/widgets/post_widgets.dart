import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  final String username;
  final String userImage;
  final String postImage;
  final int likes;
  final String caption;

  const PostWidget({
    Key? key,
    required this.username,
    required this.userImage,
    required this.postImage,
    required this.likes,
    required this.caption,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(userImage),
            ),
            title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
          ),
          // Post Image
          Image.asset(postImage, fit: BoxFit.cover),
          // Actions
          Row(
            children: [
              IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
              IconButton(icon: Icon(Icons.comment), onPressed: () {}),
              IconButton(icon: Icon(Icons.send), onPressed: () {}),
            ],
          ),
          // Likes and Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('$likes likes', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('$username: $caption'),
          ),
        ],
      ),
    );
  }
}

