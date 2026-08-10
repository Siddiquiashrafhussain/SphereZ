import 'package:flutter/material.dart';

class CommentBottomSheet extends StatefulWidget {
  final int initialCommentCount;

  const CommentBottomSheet({super.key, required this.initialCommentCount});

  @override
  State<CommentBottomSheet> createState() => _CommentBottomSheetState();
}

class _CommentBottomSheetState extends State<CommentBottomSheet> {
  final TextEditingController _commentController = TextEditingController();
  final List<Map<String, dynamic>> _comments = [];

  @override
  void initState() {
    super.initState();
    // Dummy initial comments
    _comments.addAll([
      {
        'username': 'user123',
        'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'text': 'This reel is amazing! 🔥',
        'likes': 12,
        'isLiked': false,
        'time': '2h'
      },
      {
        'username': 'nature_fan',
        'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'text': 'Wow, great capture! 😍',
        'likes': 5,
        'isLiked': true,
        'time': '5h'
      },
      {
        'username': 'john_doe',
        'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
        'text': 'Where is this?',
        'likes': 0,
        'isLiked': false,
        'time': '1d'
      },
    ]);
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addComment() {
    final text = _commentController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _comments.insert(0, {
          'username': 'current_user',
          'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
          'text': text,
          'likes': 0,
          'isLiked': false,
          'time': 'Just now'
        });
      });
      _commentController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _toggleLike(int index) {
    setState(() {
      final isLiked = _comments[index]['isLiked'];
      _comments[index]['isLiked'] = !isLiked;
      _comments[index]['likes'] += isLiked ? -1 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, controller) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[600],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${widget.initialCommentCount + _comments.length - 3} Comments',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Colors.white24),
              // Comments List
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: _comments.length,
                  itemBuilder: (context, index) {
                    final comment = _comments[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(comment['avatar']),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      comment['username'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white70),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      comment['time'],
                                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  comment['text'],
                                  style: const TextStyle(fontSize: 14, color: Colors.white),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Reply',
                                  style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () => _toggleLike(index),
                                child: Icon(
                                  comment['isLiked'] ? Icons.favorite : Icons.favorite_border,
                                  size: 16,
                                  color: comment['isLiked'] ? Colors.red : Colors.grey,
                                ),
                              ),
                              if (comment['likes'] > 0)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    '${comment['likes']}',
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              // Input Field
              SafeArea(
                child: Container(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 10,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 10,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    border: Border(top: BorderSide(color: Colors.white24)),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Add a comment...',
                            hintStyle: const TextStyle(color: Colors.white54),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.grey[900],
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.blue),
                        onPressed: _addComment,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
